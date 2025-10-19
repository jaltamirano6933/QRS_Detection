# QRS Detection Project

## 🧠 Project Overview
This project presents the **MATLAB implementation of the QRS detection algorithm** proposed by **Kim and Shin (2016)**, incorporating **adaptive filtering** and **notch enhancement** techniques for robust detection of QRS complexes in electrocardiogram (ECG) signals.  

The implementation was developed as part of the **Biosignal Processing course** at **Florida Atlantic University (FAU)**, under the Department of Electrical Engineering. The goal of this work is to identify the R-peaks in ECG signals with high accuracy, even in the presence of baseline drift and noise.

The algorithm dynamically adjusts detection thresholds based on the signal’s amplitude variation, leveraging real-time adaptation principles to minimize false detections and improve sensitivity and specificity.

---

## ⚙️ Methodology
1. **Preprocessing:**  
   - Removal of baseline wander and 60 Hz power-line interference using a notch filter.  
   - Adaptive filtering to enhance signal-to-noise ratio.  

2. **Feature Extraction:**  
   - Slope, amplitude, and energy characteristics of the QRS complex are computed.  

3. **Adaptive Thresholding:**  
   - Thresholds are automatically updated based on prior detected peaks.  

4. **Decision Rule:**  
   - QRS peaks are confirmed by comparing local maxima to adaptive criteria.

---

## 📊 Results
A comparative analysis using MIT-BIH database sample record **100.mat** demonstrates reliable R-peak detection and accurate RR-interval estimation.  
The figure `features_100.png` illustrates the detected QRS complexes, while `Comparative_Result.m` shows the statistical performance of the algorithm compared with fixed-threshold approaches.

---

## 📁 Repository Structure
- `QRS_Detection.m` → Main algorithm implementation  
- `adaptive_thresholds.m` → Adaptive threshold computation  
- `check_variation_criteria.m` → Signal variation criteria  
- `enforce_refractory.m` → Refractory period logic  
- `level_stabilizer.m` → Signal level normalization  
- `Comparative_Result.m` → Comparative performance analysis  
- `100.mat` → Sample ECG signal  
- `features_100.png` → Visualization of detected features  

---

## 🧩 References
- Kim, B.-S., & Shin, H.-S. (2016). *Robust QRS detection algorithm based on signal derivative and adaptive thresholding*. **Biosignal Processing Journal**.  
- MIT-BIH Arrhythmia Database. *PhysioNet*.

---

## 🎓 Author
**Julio Altamirano**  
Ph.D. Student in Electrical Engineering  
Florida Atlantic University – Boca Raton, FL, USA  

🔗 [GitHub Repository](https://github.com/jaltamirano6933/QRS_Detection)  
📺 [YouTube Presentation](https://www.youtube.com/watch?v=2jYohlfqJ_I)

