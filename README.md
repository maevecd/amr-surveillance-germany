# amr-surveillance-germany
Tracking Germany’s progress towards the EU 2030 antimicrobial resistance targets using ECDC EARS-Net and WHO GLASS data (R, Quarto).

## Data source & acknowledgement

This project uses antimicrobial resistance surveillance data from the ECDC Surveillance Atlas of Infectious Diseases (EARS-Net), reported by EU/EEA Member States. ECDC and the reporting Member States are acknowledged as the source.

`data/ears_tidy.csv` is derived from the original export (reshaped, % resistant recalculated; see `R/02_tidy.R`). The analysis and interpretation are my own and do not necessarily reflect the views of ECDC.

Full source details and citation: [`data-raw/README.md`](data-raw/README.md)

> European Centre for Disease Prevention and Control (ECDC). Surveillance Atlas of Infectious Diseases – Antimicrobial resistance (EARS-Net data reported by EU/EEA Member States). Stockholm: ECDC; 2026. Available at: https://atlas.ecdc.europa.eu/public/index.aspx [accessed 19 Nov 2026].
