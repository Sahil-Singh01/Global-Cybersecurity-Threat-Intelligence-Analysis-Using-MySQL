# SQL Validation Checklist

Use this quick checklist before trusting an aggregate or ranking query.

- [ ] Confirm the row count and grain of the source table.
- [ ] Check for duplicate incident IDs before joining tables.
- [ ] Inspect missing values in grouping and metric columns.
- [ ] Verify aggregate calculations on a small sample.
- [ ] Use consistent units for financial loss and resolution time.
- [ ] Check whether rankings should include ties.
- [ ] Label findings as descriptive, not causal, unless the analysis supports causality.

These checks help catch common reporting errors; they do not replace validation against the source data.
