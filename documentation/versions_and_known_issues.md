# Versions and known issues

## Which file this repository documents

The DAX, Power Query and model documentation were extracted from the author's local working file, `SUPPPLY CHAIN.pbix`, last saved 12 December 2026.

* **Match with the live report:** all 37 visible titles and subtitles that I checked on the live published report also appear in this file.
* **Gallery copy:** they also appear in the copy downloaded from the ZoomCharts contest gallery on 19 November 2026.
* **Edits after the award:** the challenge was awarded in **May 2026**. The local file was saved later, so it may contain refinements made after judging. A publish-to-web link always shows the latest published version.

## Pages

The report has four published pages: Overview, Risks, Inventory and Intelligence. The challenge brief *recommended* up to three pages.

## Model notes (documented, not altered)

1. **Unused field-parameter tables.**
   * `Parameter 3`, `Parameter 4` and `Parameter 5` are not used by any visual.
   * `Parameter 5` contains a syntax error (a missing parenthesis in `NAMEOF('Calculated Measures'[Closing Stock],0)`), which is why Power BI marks it with a warning.
   * `Parameter 6` is the working version used on the Inventory page.
2. **`Closing Stock` adds up monthly snapshots.**
   * `Closing Stock = SUM(Inventory_Snapshots[ClosingStock])` adds snapshot quantities across every month in the current selection.
   * For a point-in-time stock level, select a single month. The donut totals on the Inventory page (≈2M units) therefore show cumulative snapshot volume for the selected period.
3. **Unused source calendar.** The model uses its own DAX calendar (2024–2025) rather than the workbook's `Dim_Date` sheet. Both cover the same dates.

## Not included

* **The `.pbix` file and the dataset.** No redistribution licence was given; the report is shared through its published link.
* **Local file paths.** They were removed from the Power Query code and replaced with `SourcePath`.
