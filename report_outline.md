# Report outline (journal-style)

## 1. Introduction & Motivation
- Problem importance and clinical relevance.
- Short overview of QRS detection literature.
- Contribution of the chosen algorithm (Kim & Shin) and this project’s enhancements.

## 2. Related Work
- 3–5 algorithms (Pan–Tompkins, Christov, etc.).
- Strengths/limitations relevant to noisy/real-time scenarios.

## 3. Methods
- Dataset (MIT-BIH), records used, annotation policy, tolerance window.
- Pipeline: BPF (5–25 Hz, FIR ~64 taps), x^2, MAF1 (~0.15 s), adaptive thresholds (signal/noise), MAF2 (~0.2 s) on energy variation (3 criterios), stabilizer, decision + RP ~150 ms.
- Enhancements proposed (e.g., notch 50/60 Hz, adaptive windows, hysteresis, causal vs acausal).

## 4. Experiments
- Records tested (e.g., 100, 119, 203).
- Baseline vs Enhanced; parameter table.
- Metrics: TP, FP, FN, SE, PPV; tolerance ±100 ms.
- Runtime considerations (real-time viability).

## 5. Results
- Tables (per record) and overall.
- Figures: pipeline example, noisy record 119, comparison plot SE/PPV.

## 6. Discussion
- Where it works best / failure cases.
- Impact of each enhancement.

## 7. Conclusion & Future Work
- Key takeaways and next steps.

## References
- Follow your course’s citation style.
