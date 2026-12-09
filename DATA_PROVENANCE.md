# Data provenance and limitations

The original analysis used the [MrAirspace / aircraft-flight-schedules](https://github.com/MrAirspace/aircraft-flight-schedules) archive by Sebastiaan Menger, derived from ADS-B observations from ADSBlol, callsign/route validation data from vradarserver / Andrew Whewell, and aircraft enrichment from adsbdb. Refer to the upstream [ODbL 1.0 license](https://github.com/MrAirspace/aircraft-flight-schedules/blob/main/LICENSE-ODbL.txt) and comply with attribution and applicable database-sharing terms if redistributing source or derived databases. Raw and filtered flight-level datasets are not included in this repository. The archived HTML and preview charts are outputs of the original analysis, with attribution retained in the reports.

## Recovery and reproducibility

- The two R Markdown analysis files are recovered original versions (v2 and v3.2). Both are retained unmodified.
- The two rendered reports are historical snapshots of the original run on 29 October 2026. Only the local personal directory prefix was removed from the HTML. The charts and analytical results were not recomputed or changed.
- The original `airlines.csv` was not recovered. The included lookup is reconstructed from the full operator table of the v2 HTML, retaining all 42 observed code/name pairs. The original run reported 43 configured codes but only 42 matched; the unused code cannot be identified with certainty. Replacing this reconstructed lookup with the original file, if available, is recommended for exact reproducibility.
- `raw/manifest.csv` records the 11 historical filenames and rounded file sizes. It does not guarantee that current upstream assets are byte-identical. The render helper explicitly uses the observed study end date (30 September 2026) rather than the original v2 parameter of 28 October 2026; all original recorded observations ended 30 September 2026.
- Input release availability, package versions, missing timestamps, changes in ADS-B coverage, and extraction settings may affect reproduced counts. The packaged code has not been freshly rendered against the multi-gigabyte archive.

## Interpretation

These records are reconstructed observed tracks, not an official census of Canadian airline flights. Callsign prefixes may collide with other operators. Airport candidates may be ambiguous; track timestamps are not guaranteed to be scheduled or actual gate times. Coverage varies by time and region. The archive alone does not support true market share, passenger demand, ticket revenue, delay or cancellation rates, load factor, or actual aircraft utilization. The advanced analysis uses strict quality screening and comparative calendar alignment but does not eliminate those limitations. Ground gaps are proxies, not actual turnaround times.

## Code licensing

No new open-source code license has been selected on behalf of the repository owner. The upstream dataset license is separate from licensing the project code. Review the applicable license obligations before publishing and choose a code license if desired.
