# CMV and EBV Serology Data Flow — What Dr. Lease Sees

## The Page She Uses

`immunosup.aspx.cs` — the "Immunosuppression MD Review" page. It displays two bullet items under the serology findings header:

- **CMV Status:** `Donor POS/NEG/UNK`, `Recipient Positive/Negative`
- **EBV Status:** `Donor POS/NEG/UNK`, `Recipient EBVIgG Positive/Negative`

---

## Where Each Value Comes From

### Recipient CMV & EBV (antibody status)

**For non-lung/non-VCA organs** (liver, kidney, kidney-pancreas, heart):

| Field Displayed | DB Table | DB Column | Entered Via |
|----------------|----------|-----------|-------------|
| Recipient CMV | `IDClinical` | `CMVAb` | `vbs/ID/InfectiousDisease.asp` |
| Recipient CMV (fallback) | `IDClinical` | `CMVIgG` | `vbs/ID/InfectiousDisease.asp` |
| Recipient EBV | `IDClinical` | `EBVIgG` | `vbs/ID/InfectiousDisease.asp` |

Logic in `immunosup.aspx.cs` (line ~480):
```csharp
sql = new SqlCommand("SELECT * FROM IDClinical WHERE PatientID = " + patientId, conn_max);
// ...
recCMV    = rs["CMVAb"].ToString();
recCMVIgG = rs["CMVIgG"].ToString();
recEBVIgG = rs["EBVIgG"].ToString();
```

Display logic (line ~543):
- CMV: If `CMVAb == "Positive"` OR `CMVIgG == "Positive"` → shows "Recipient Positive", else "Recipient Negative"
- EBV: Shows "Recipient EBVIgG {value}" directly

**For lung/VCA organs:**

Recipient CMV and EBV are pulled LIVE from the MIND lab databases instead of `IDClinical`:
- CMV: `function.GetLabCMV()` → queries MIND for mcodes `CMVGR` and `CMVRES`
- EBV: `function.GetLab()` with mcode `EBVIGG`, labnum `71` → queries MIND for most recent EBV IgG result

### Donor CMV & EBV

Donor values come from organ-specific transplant clinical tables, selected by transplant type:

| Organ | DB Table | CMV Column | EBV Column | Entered Via |
|-------|----------|------------|------------|-------------|
| Liver | `TxLClinical` | `LCMV` | `LEBV` | `vbs/transplant/donor.asp` |
| Kidney | `TxKClinical` | `KCMV` | `KEBV` | `vbs/transplant/donor.asp` |
| Lung | `LungTransplants` | `LCMV` | `LEBV` | `vbs/lung/transplant/donor.asp` |
| Heart | `HeartTransplants` | `LCMV` | `LEBV` | `vbs/transplant/donor.asp` (heart section) |
| Pancreas | `TxKPClinical` | `PCMV` | `PEBV` | `vbs/transplant/donor.asp` |

Logic in `immunosup.aspx.cs` (line ~340-465):
```csharp
if (txLiver)       { /* SELECT * FROM TxLClinical  → LCMV, LEBV */ }
else if (txKidney) { /* SELECT * FROM TxKClinical  → KCMV, KEBV */ }
else if (app == "lung")  { /* SELECT * FROM LungTransplants → LCMV, LEBV */ }
else if (app == "heart") { /* SELECT * FROM HeartTransplants → LCMV, LEBV */ }
// ... pancreas uses TxKPClinical → PCMV, PEBV
```

Values are stored as: `POS`, `NEG`, `UNK` (radio buttons on donor form).

---

## Data Entry Points (Where Staff Type It In)

### Recipient Serology Entry
1. **Pre-Transplant:** `vbs/pre-tx/serology.asp` → writes to `PreTxClinical` table
   - Fields: CMVAb, CMVIgG, CMVIgM, CMVDNA, EBVIgG, EBVIgM, EBVDNA
   - Also auto-copies positive results to `IDClinical` (lines ~345-390)

2. **Post-Transplant / ID Screen:** `vbs/ID/InfectiousDisease.asp` → writes to `IDClinical` table
   - Same fields as above
   - This is the table `immunosup.aspx.cs` reads from for non-lung organs

3. **Follow-Up:** `vbs/follow-up/serology.asp` → writes to `PreTxClinical` (follow-up context)

### Donor Serology Entry
1. **Donor Form:** `vbs/transplant/donor.asp` → writes to organ-specific tables
   - Liver section → `TxLClinical` (LCMV, LEBV)
   - Kidney section → `TxKClinical` (KCMV, KEBV)
   - Pancreas section → `TxKPClinical` (PCMV, PEBV)
   - Radio buttons: POS / NEG / UNK

2. **Lung Donor:** `vbs/lung/transplant/donor.asp` → `LungTransplants` (LCMV, LEBV)

---

## Summary: The Two Fields They Need

To replicate what Dr. Lease sees on the immunosup page:

| What She Sees | Source Table | Source Column(s) | Possible Values |
|---------------|-------------|-----------------|-----------------|
| **CMV Recipient** | `IDClinical` | `CMVAb`, `CMVIgG` | Positive, Negative, Not Done, Pending, UNK/Cannot Disclose |
| **CMV Donor** | `TxLClinical` / `TxKClinical` / `LungTransplants` / `HeartTransplants` / `TxKPClinical` | `LCMV` / `KCMV` / `PCMV` | POS, NEG, UNK |
| **EBV Recipient** | `IDClinical` | `EBVIgG` | Positive, Negative, Not Done, Pending |
| **EBV Donor** | Same donor tables as CMV | `LEBV` / `KEBV` / `PEBV` | POS, NEG, UNK |

For lung/VCA patients, recipient values come from MIND lab databases instead (live query, not stored in MAX).
