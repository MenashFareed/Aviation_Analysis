# Canadian Aviation — Airline Operations & Network Analytics

Independent aviation analytics project | October 2026  
**R · SQL · DuckDB · Apache Parquet · ggplot2 · R Markdown**

A reproducible flight-level analytics pipeline examining Canadian operating-carrier networks, observed flight activity, route competition and aircraft rotations from January 2024 through September 2026. Built to explore questions relevant to airline network planning, operational benchmarking and commercial strategy using publicly available ADS-B-derived observations.

## Project highlights

| Metric | Original analysis |
|---|---:|
| Observed Canadian-code matches | 2,182,974 |
| Quality-filtered observations (nine core codes) | 1,286,615 |
| Operator codes with observed records | 42 |
| Distinct identified directional routes (base analysis) | 19,221 |
| Quarterly source files | 11 |

## Reports

- [Advanced flight-level analysis (v3.2)](docs/index.html) — carrier comparisons, route network evolution, concentration and aircraft rotations.
- [Base flight-level analysis (v2)](docs/flight-level-analysis.html) — data ingestion, cleaning, validation and descriptive analysis.

The HTML reports contain the original tables and visualizations. Download and open locally, or enable GitHub Pages from the `main` branch, `/docs` folder to view the advanced report in a browser. GitHub's file viewer does not render full HTML reports as websites.

## Selected findings

- The original advanced analysis retained 1.29 million records after requiring callsign-prefix agreement, distinct resolved airports and plausible observed durations, focusing on nine core operating codes.
- Vancouver–Calgary (CYVR–CYYC) was the largest multi-code corridor in the filtered comparison, with 49,444 recorded legs.
- Air Canada (ACA) had the greatest observed departure-airport breadth in the comparison, with 386 distinct resolved origins. This is a coverage-dependent measure, not the number of officially served airports.
- Jazz (JZA) had the most stable recorded active-corridor set under the report's comparison (Jaccard similarity 0.688).

These are findings within the observed dataset, not official market shares, passenger counts or profitability metrics.

### Analysis previews

![Monthly observed operator activity](docs/assets/operator-activity.png)

![Dependence on the largest recorded departure airport](docs/assets/airport-concentration.png)

## Analytical workflow

```text
Quarterly ADS-B-derived Parquet files (11 releases)
    -> DuckDB SQL extraction + operator lookup
    -> Date and source-quarter checks + airport parsing
    -> Local flight-level database and descriptive reporting (v2)
    -> Callsign / route / duration quality screening (v3.2)
    -> Comparative network metrics, charts and Excel summaries
```

The advanced report evaluates comparable-period activity, corridor concentration (HHI), route entry/exit and Jaccard stability, airport dependence, direction imbalance, aircraft rotations and ground-gap proxies, route-adjusted observed durations, and monthly recording anomalies. May 5–7 calendar alignment is configurable in the advanced analysis.

## Run locally

1. Install [R](https://cran.r-project.org/), and [RStudio](https://posit.co/download/rstudio-desktop/) or standalone [Pandoc](https://pandoc.org/installing.html). Allow several gigabytes for the original Parquet inputs plus additional space for the local database and outputs.
2. Clone or download this repository and open a terminal in its root. Install packages:

   ```bash
   Rscript scripts/install_packages.R
   ```

3. Download the 11 Parquet inputs from the [upstream releases](https://github.com/MrAirspace/aircraft-flight-schedules/releases). Follow [raw/README.md](raw/README.md) and [the source manifest](raw/manifest.csv); the raw files are deliberately excluded.
4. Render both reports, in dependency order:

   ```bash
   Rscript scripts/render_reports.R
   ```

   Alternatively, open `Canadian_Aviation_Flight_Level_Analysis_v2.Rmd` in RStudio and knit it first; then knit `Canadian_Aviation_Advanced_Analysis_v3_2.Rmd`. The base report creates `analysis_output/canadian_flight_analysis.duckdb`; the advanced report queries it. Set `rebuild: true` when input files, the operator lookup, or dates change. Review the YAML parameters to adjust scope, memory or export options.

The helper writes new HTML reports to `generated_reports/`; DuckDB, filtered Parquet and Excel output go to `analysis_output/`. Both directories are ignored by Git. Historical reports in `docs/` remain untouched.

## Repository contents

| File / folder | Purpose |
|---|---|
| `Canadian_Aviation_Flight_Level_Analysis_v2.Rmd` | Original extraction and base analysis |
| `Canadian_Aviation_Advanced_Analysis_v3_2.Rmd` | Original final advanced analysis |
| `airlines.csv` | Reconstructed lookup from original 42 observed codes |
| `raw/` | Source manifest and input instructions |
| `scripts/` | Package setup and sequential render helper |
| `docs/` | Original HTML reports (local personal paths removed) and chart previews |
| `DATA_PROVENANCE.md` | Attribution, reconstruction notes and analytical limitations |

## Methodological boundaries and credits

The source is reconstructed ADS-B flight tracks, not a comprehensive operations census. Coverage, operator identity and inferred airport assignments are imperfect. Ground-gap measures are proxies, and no actual schedule-delay, passenger demand, airline revenue or cancellation rates are inferred. See [DATA_PROVENANCE.md](DATA_PROVENANCE.md) for full details, including the reconstructed operator lookup and reproducibility limitations.

Data source: [MrAirspace / aircraft-flight-schedules](https://github.com/MrAirspace/aircraft-flight-schedules) (Sebastiaan Menger), ADSBlol, vradarserver / Andrew Whewell and adsbdb. Upstream data are subject to the applicable [ODbL 1.0 license](https://github.com/MrAirspace/aircraft-flight-schedules/blob/main/LICENSE-ODbL.txt).
