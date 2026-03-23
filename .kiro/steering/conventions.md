# MAX Database — Key Conventions and Patterns

## Naming Conventions

### Organ Prefixes on Donor Columns
Donor clinical tables use single-letter prefixes for organ type:
- `L` = Liver (e.g., `LCMV`, `LEBV`, `LHIV`, `LHCV`)
- `K` = Kidney (e.g., `KCMV`, `KEBV`)
- `P` = Pancreas (e.g., `PCMV`, `PEBV`)
- `I` = Intestinal (e.g., `ICMV`, `IEBV`)

Heart and Lung reuse the `L` prefix columns in their own tables (`HeartTransplants`, `LungTransplants`).

### Form Field Naming
- Form fields use `txt` prefix: `txtCMVAb`, `txtEBVIgG`, `txtLCMV`, etc.
- Donor fields include organ prefix: `txtLCMV`, `txtLEBV`, `txtKCMV`, etc.

### Table Naming
- `PreTx{Organ}Clinical` — Pre-transplant clinical data per organ
- `Tx{L|K|KP}Clinical` — Transplant donor clinical data
- `ID{table}` — Infectious Disease module tables
- `IDReview{CMV|EBV}` — ID review/monitoring tables
- `Immuno{table}` — Immunosuppression module tables

## Data Flow Patterns

### Serology Cascade
1. Staff enters recipient serology in `vbs/pre-tx/serology.asp` → `PreTxClinical`
2. Positive results auto-copy to `IDClinical` (code in serology.asp lines ~345-390)
3. ID team can also directly edit `IDClinical` via `vbs/ID/InfectiousDisease.asp`
4. `immunosup.aspx.cs` reads from `IDClinical` for display

### Lab Result Resolution (function.cs)
When pulling live labs, the system checks three sources and uses the most recent:
1. MIND-U (UW Medical Center) — `conn_mindU`
2. MIND-H (Harborview) — `conn_mindH`
3. MAX local `LabValues` table — `conn_max`

Comparison is by `collect_dttm` / `LabDate`; most recent wins.

### Lung/VCA Exception
Lung and VCA organs bypass `IDClinical` for recipient serology and query MIND databases directly via `function.GetLabCMV()` and `function.GetLab()`. This means lung recipient CMV/EBV status is always live from the lab system, not manually entered.

## Code Patterns

### Classic ASP (VBS) Pages
- Use `ADODB.Recordset` and `ADODB.Command` objects
- SQL built via string concatenation (no parameterized queries)
- Form data accessed via `Request.Form("fieldName")`
- Query string params via `Request.QueryString("param")`

### ASP.NET (C#) Pages
- Use `SqlCommand` / `SqlDataReader`
- Connection strings stored in `Session["conn_max"]`
- Shared functions in `function.cs` (static methods)
- Pages inherit from `System.Web.UI.Page`

## Session / Connection Management
- `conn_max` — Main MAX database connection (SQL Server)
- `conn_mindU` — UW MIND lab database
- `conn_mindH` — Harborview MIND lab database
- Connection strings stored in ASP Session state
