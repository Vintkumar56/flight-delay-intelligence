# Data Directory

This directory contains all data files used in the Flight Delay Intelligence System project.

## Structure

- **raw/**: Contains original, unprocessed data files in their original format (CSV, Excel, Parquet, etc.). These files are not modified directly.
- **processed/**: Contains cleaned, transformed, and analysis-ready data files. These are generated from the raw data through preprocessing pipelines.

## Data Management

- Raw data files are tracked in `.gitignore` to prevent large files from being committed to the repository.
- Processed data should be generated through reproducible scripts in the `src/` directory.
- Data documentation and schema information can be found in `docs/Data_Dictionary.md`.

## Guidelines

- Never modify raw data files directly. Create copies in the processed directory instead.
- Use consistent naming conventions for processed files (e.g., `flights_cleaned_2024.csv`).
- Document any data transformations in the corresponding analysis notebooks or scripts.
