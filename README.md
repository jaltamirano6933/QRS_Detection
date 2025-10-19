# QRS Project (Kim & Shin, 2016) — MATLAB

This repo contains a scaffold to implement and evaluate a QRS detection algorithm based on energy criteria (Kim & Shin, PLOS ONE, 2016).

## Structure
```
QRS_Project/
 ├─ data/mitdb/        # Place MIT-BIH records here: 100.dat/.hea, 119.*, 203.*, etc.
 ├─ code/              # MATLAB .m files (pipeline + helpers)
 ├─ results/           # Saved figures and tables
 ├─ report/            # Paper draft / notes
 └─ slides/            # Presentation outline
```

## Quick start
1) Download a few records from the MIT-BIH Arrhythmia Database and place them under `data/mitdb/` (e.g., 100.dat/.hea, 119.dat/.hea).
2) In MATLAB: add `code/` to path and run:
```matlab
cd <path-to>/QRS_Project
addpath code
qrs_main('100');   % then try '119' and '203'
```
3) Metrics (SE, PPV) will be stored under `results/tables/` and figures under `results/figures/`.

## Notes
- If you have the WFDB Toolbox installed, `load_mitdb_record.m` will use `rdsamp`/`rdann`. Otherwise, you can convert records to a `.mat` with variables: `ecg` (Nx1), `fs` (scalar), `ann_locs` (indices).
- The core blocks to refine are: bandpass (5–25 Hz), MAF1 (energy), dual adaptive thresholds, MAF2 (energy variation) with 3 criteria, and decision + refractory period.
- TODOs are marked inside the code where you can implement the paper’s exact rules.
