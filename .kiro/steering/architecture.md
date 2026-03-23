# MAX Transplant Tracking Database - Architecture Overview

## Technology Stack
- Classic ASP (VBScript) for most UI pages under `vbs/`
- ASP.NET Web Forms (C#) for newer pages (`.aspx` / `.aspx.cs`)
- Microsoft SQL Server backend
- Two external lab databases: **MIND-U** (UW) and **MIND-H** (Harborview) — queried for live lab results

## Application Structure

```
max/
├── vbs/                        # Classic ASP pages (bulk of the app)
│   ├── pre-tx/                 # Pre-transplant workup
│   │   └── serology.asp        # Recipient serology entry (pre-tx)
│   ├── follow-up/
│   │   └── serology.asp        # Recipient serology entry (post-tx)
│   ├── transplant/
│   │   ├── donor.asp           # Donor data entry (all organs)
│   │   └── storedVessel.asp    # Stored vessel/organ summary
│   ├── ID/                     # Infectious Disease module
│   │   ├── InfectiousDisease.asp   # ID clinical data entry
│   │   ├── MDConfirmation.asp      # MD review of CMV donor/recipient status
│   │   ├── listIDReviewCMV.asp     # CMV serology reports by organ
│   │   ├── listIDReviewEBV.asp     # EBV serology reports by organ
│   │   ├── ListPreemptiveCMV.asp   # CMV preemptive therapy list
│   │   ├── ListPreemptiveEBV.asp   # EBV preemptive therapy list (VBS)
│   │   └── preemptiveEBVPatient.asp
│   ├── heart/ID/
│   │   └── InfectiousDisease.asp   # Heart-specific ID entry
│   ├── lung/
│   │   ├── transplant/donor.asp    # Lung donor data
│   │   └── reports/ListTxEBV.asp   # Lung EBV report
│   ├── immunoRoadmap/
│   │   └── Roadmap.asp             # Immunosuppression roadmap
│   └── reports/
│       ├── UNOSTRRimport.asp       # UNOS reporting (uses serology)
│       ├── OpNoteMind.asp          # Op note generation
│       ├── OpNoteBackMind.asp      # Op note (back page)
│       ├── ImmunoReviewPrint.asp   # Immunosuppression review print
│       └── labs.asp                # Lab results display
├── immunosup.aspx.cs           # **THE PAGE DR. LEASE USES** — Immunosuppression MD Review
├── EBVPreempList.aspx.cs       # EBV preemptive monitoring list (ASPX)
├── RDSerology.aspx.cs          # Recipient/Donor Serology summary page
├── function.cs                 # Shared utility functions (GetLab, GetLabCMV, etc.)
├── rpt/                        # Reports (ASPX)
│   ├── lungImmunosup.aspx.cs   # Lung immunosuppression report
│   └── lungCmvMonitor.aspx.cs  # Lung CMV monitoring
└── lung/
    └── patTestSchedule.aspx.cs # Lung test scheduling
```

## Key Database Tables

### Recipient Serology (CMV/EBV antibody status)
| Table | Used For | Key Columns |
|-------|----------|-------------|
| `PreTxClinical` | Pre-tx serology (all organs) | CMVAb, CMVIgG, CMVIgM, EBVIgG, EBVIgM, CMVDNA, EBVDNA |
| `IDClinical` | ID clinical serology (post-tx) | CMVAb, CMVIgG, CMVIgM, EBVIgG, EBVIgM, HBsag, HBcab, HCab, HIVScreening, Toxoplasma |
| `PreTxLClinical` | Liver-specific pre-tx | Same serology columns |
| `PreTxKPClinical` | Kidney/Pancreas pre-tx | Same serology columns |
| `PreTxLungClinical` | Lung pre-tx | Same serology columns |
| `PreTxHeartClinical` | Heart pre-tx | Same serology columns |
| `PreTxVCAClinical` | VCA pre-tx | Same serology columns |

### Donor Serology (CMV/EBV status)
| Table | Used For | CMV Column | EBV Column |
|-------|----------|------------|------------|
| `TxLClinical` | Liver donor | LCMV | LEBV |
| `TxKClinical` | Kidney donor | KCMV | KEBV |
| `Transplants` (joined) | General tx | DonorCMVStatus | — |
| `HeartTransplants` | Heart donor | LCMV | LEBV |
| `LungTransplants` | Lung donor | LCMV | LEBV |

### Supporting Tables
| Table | Purpose |
|-------|---------|
| `Transplants` | Master transplant record; also stores DonorCMVStatus, RecipientCMVStatus after MD confirmation |
| `IDReviewCMV` | CMV monitoring/review tracking |
| `IDReviewEBV` | EBV monitoring/review tracking |
| `IDReviewEBVProtocol` | EBV D+/R- monitoring schedule (weeks 2-10, months 3-12) |
| `IDSerologyCode` | Lookup table for serology test codes |
| `LabValues` | MAX-local lab results cache |
| `ImmunoCMVProphylaxis` | CMV prophylaxis tracking |
| `ImmunoReview` | Immunosuppression review records |

### Database Views (in `max_adm` schema)
| View | Purpose |
|------|---------|
| `max_adm.ListIDReviewLTxSerology` | Liver tx serology (joins donor + recipient) |
| `max_adm.ListIDReviewKTxSerology` | Kidney tx serology |
| `max_adm.ListIDReviewKPTxSerology` | Kidney/Pancreas tx serology |
| `max_adm.listIDReviewEBV` | EBV review list |

## External Lab Databases (MIND)
- **conn_mindU** — UW Medical Center lab system
- **conn_mindH** — Harborview Medical Center lab system
- Queried via `function.GetLab()` and `function.GetLabCMV()` for live results
- Uses `mcode` values: `CMVGR`, `CMVRES`, `EBVIGG` and lab battery numbers
