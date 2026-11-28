# Project Structure Documentation

This document describes the purpose and organization of each folder in the Flight Delay Intelligence System project.

## Directory Structure

```
Flight-Delay-Intelligence-System/
│
├── data/
├── database/
├── sql/
├── results/
├── docs/
├── notebooks/
├── dashboard/
├── src/
├── tools/
├── presentation/
├── images/
├── tests/
├── requirements.txt
├── README.md
└── .gitignore
```

## Folder Descriptions

### data/
**Purpose**: Storage for all data files used in the project.

**Subdirectories**:
- `raw/`: Original, unmodified data sources from external providers
- `processed/`: Cleaned, transformed, and analysis-ready datasets
- `README.md`: Documentation of data sources, processing steps, and data lineage

**Contents**: 
- `flight_delays_cleaned.csv` - Main processed dataset with 1.7M flight records

### database/
**Purpose**: SQLite database storage for structured data access.

**Contents**:
- `flight_delays.db` - SQLite database containing the flight_delays_cleaned table with indexes for performance optimization

**Usage**: Provides efficient SQL-based querying and analysis capabilities.

### sql/
**Purpose**: All SQL query files organized by analysis module.

**Files**:
- `schema.sql` - Database schema definition and index creation
- `executive_kpis.sql` - Executive-level operational KPIs (4 queries)
- `airline_performance.sql` - Airline-specific performance metrics (5 queries)
- `airport_analysis.sql` - Airport performance analysis (5 queries)
- `route_analysis.sql` - Route-level performance insights (5 queries)
- `time_analysis.sql` - Temporal pattern analysis (5 queries)
- `aircraft_analysis.sql` - Aircraft performance metrics (5 queries)
- `delay_intelligence.sql` - Comprehensive delay intelligence (5 queries)
- `delay_analysis.sql` - Delay cause analysis (1 query)

**Standards**: All SQL files follow consistent formatting with:
- Professional headers with module/purpose/author information
- Business questions for each query
- Descriptive aliases
- SQL comments
- Placeholder sections for insights and recommendations

### results/
 **Purpose**: CSV exports from query execution, organized by analysis module.

**Subdirectories**:
- `executive_kpis/` - Executive KPI query results
- `airline_performance/` - Airline performance query results
- `airport_analysis/` - Airport analysis query results
- `route_analysis/` - Route analysis query results
- `time_analysis/` - Time analysis query results
- `aircraft_analysis/` - Aircraft analysis query results
- `delay_intelligence/` - Delay intelligence query results

**Usage**: Provides persistent results for reporting, visualization, and further analysis.

### docs/
**Purpose**: Project documentation and reference materials.

**Files**:
- `Data_Dictionary.md` - Variable definitions and data field descriptions
- `Business_Questions.md` - Research questions and analysis objectives
- `KPI_Definitions.md` - Key performance indicators and metrics
- `Project_Scope.md` - Project boundaries and limitations
- `Phase1_Summary.md` - Phase 1 findings and conclusions
- `Project_Structure.md` - This file, project structure documentation

### notebooks/
**Purpose**: Jupyter notebooks for exploratory data analysis and visualization.

**Usage**: Interactive analysis, data exploration, and prototype development.

### dashboard/
**Purpose**: Interactive dashboard implementation and documentation.

**Contents**:
- `README.md` - Dashboard documentation and setup instructions
- Screenshots and visualization assets

**Usage**: Provides interactive data exploration and executive reporting capabilities.

### src/
**Purpose**: Python source code for reusable functions and modules.

**Usage**: Custom Python utilities, data processing functions, and analysis modules.

### tools/
**Purpose**: Reusable execution scripts and utilities.

**Usage**: Scripts for batch query execution, data processing, and automation tasks.

### presentation/
**Purpose**: Presentation materials for stakeholder communication.

**Contents**: Slide decks, executive summaries, and presentation assets.

### images/
**Purpose**: Project images, visualizations, and graphics.

**Usage**: Charts, diagrams, screenshots, and other visual assets for documentation and presentations.

### tests/
**Purpose**: Unit and integration tests.

**Usage**: Automated testing for code quality and regression prevention.

## Configuration Files

### requirements.txt
**Purpose**: Python package dependencies.

**Contents**: 
- pandas, numpy for data processing
- matplotlib, seaborn, plotly for visualization
- jupyter for notebook support
- pytest for testing

### .gitignore
**Purpose**: Git ignore rules to exclude unnecessary files from version control.

**Excludes**:
- Python cache files
- Virtual environments
- Jupyter checkpoints
- Raw data files
- Database files
- IDE configurations
- OS-specific files

### README.md
**Purpose**: Project overview and getting started guide.

**Contents**: Project description, structure, installation instructions, and usage guidelines.

### LICENSE
**Purpose**: Project license information.

## Data Flow

1. **Raw Data** → `data/raw/`
2. **Processing** → `data/processed/`
3. **Database Import** → `database/flight_delays.db`
4. **SQL Queries** → `sql/`
5. **Query Execution** → `results/`
6. **Analysis** → `notebooks/`
7. **Visualization** → `dashboard/`
8. **Documentation** → `docs/`

## Best Practices

- Keep raw data separate from processed data
- Document all data transformations
- Use consistent SQL formatting across all query files
- Maintain clear separation between code, data, and results
- Update documentation when adding new analysis modules
- Use version control for all code and documentation
