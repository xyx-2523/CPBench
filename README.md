# CPBench release package

CPBench is a manually curated, topology-aware benchmark for evaluating cyclic peptide–protein complex modeling. The benchmark contains 86 experimentally determined complexes released after 2021-09-30, paired with a historical receptor reference set of 227 complexes. Entries are annotated for peptide sequence, cyclization chemistry, residue class, target class and target–family overlap. Seven predictors are included: AF3-SMI, HighFold1, HighFold2, HighFold3, AfCycDesign, CyclicBoltz1 and CABS-dock.

## Package structure

```
发布包/
├── README.md
├── Dataset/
│   ├── CPBench_603_candidate_records.csv
│   ├── CPBench_313_curated_records.csv
│   └── CPBench_86_benchmark_records.csv
├── Cases/
│   ├── <PDB_ID>/
│   │   ├── input/reference/     native structures, sequences, SMILES and CONTENTS.txt
│   │   ├── input/<Model>/       model-specific inputs and command scripts
│   │   └── output/<Model>/      selected top-1 structural outputs
│   ├── CASE_INDEX.csv
│   ├── MODEL_COVERAGE.csv
│   ├── MODEL_INPUT_COVERAGE.csv
│   ├── MSA_PROVENANCE.csv
│   ├── RELEASE_MANIFEST.csv
│   └── CHECKSUMS.sha256
└── Tables/
    └── CPBench_86_results_tables.xlsx
```

## Components

### Dataset
- `CPBench_603_candidate_records.csv` — PDB candidate records retained from the initial screen, with structure and chemistry annotations.
- `CPBench_313_curated_records.csv` — all 313 curated records: 227 historical reference complexes and 86 benchmark complexes.
- `CPBench_86_benchmark_records.csv` — final benchmark annotations, including target class, cyclization and residue classes, terminal modification and family-overlap group.

### Cases
- One directory per benchmark PDB entry (`<PDB_ID>`), containing reference structures/annotations, method-specific inputs and selected top-1 outputs where available.
- `input/reference/CONTENTS.txt` is the local file dictionary for each reference directory.
- `CASE_INDEX.csv` lists per-case chemistry and available input/covered models.
- `MODEL_COVERAGE.csv` and `MODEL_INPUT_COVERAGE.csv` summarize final output coverage and input compatibility by method.
- `MSA_PROVENANCE.csv` documents receptor-MSA source for the HighFold2 and CyclicBoltz1 entries with non-default MSA handling.
- `RELEASE_MANIFEST.csv` lists retained files and top-1 selection policy for each covered case–model pair.
- `CHECKSUMS.sha256` contains SHA-256 checksums for packaged case files and metadata.
- `8R8U/input/CyclicBoltz1/custom_ccd/CCD_NOTES.md` describes the custom CCD used for that entry.

### Tables
The Excel workbook contains seven worksheets:

- `model_performance_summary_86` — model-level summary statistics.
- `structural_success_86` — strict/lenient structural success counts and percentages.
- `per_case_metrics_413` — final per-model/per-case structure, contact and Rosetta metrics.
- `pocket_descriptors_86` — native pyKVFinder pocket descriptors.
- `benchmark_cases_86` — benchmark IDs, PDB release dates and classifications.
- `method_coverage_86` — coverage counts/fractions by method and chemistry stratum.
- `missing_model_case_pairs_86` — model–case pairs without an output.

## Data conventions

- PDB dates in annotations follow PDB release dates.
- Blank metric cells indicate unavailable or non-applicable values; they are not zeros. Lower is better for RMSD and Rosetta dG_separated; higher is better for Fnat and Rosetta shape complementarity.
- Model coverage is method-specific. CABS-dock has no heavy-atom Fnat; AF3-SMI and CABS-dock have no Rosetta scores; Rosetta scores are unavailable for seven CyclicBoltz1 cases.
