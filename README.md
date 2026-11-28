# 🏥 Drivers of Patient Satisfaction & Willingness to Recommend
### Multivariate analysis of a hospital patient-experience survey (IBM SPSS)

An end-to-end multivariate analysis of 299 hospital patient-experience survey responses. It covers data screening, exploratory factor analysis, multiple linear regression and hierarchical binary logistic regression. The goal is to find which parts of the hospital experience drive **patient satisfaction** and whether a patient **would recommend** the hospital.

Everything is reproducible from the raw CSV with **one SPSS syntax file**, using base SPSS only (no add-on modules).

![SPSS](https://img.shields.io/badge/IBM%20SPSS-Statistics-052FAD)
![Methods](https://img.shields.io/badge/methods-EFA%20·%20MLR%20·%20Logistic%20Regression-informational)

---

## 📌 Key findings

| Analysis | Result |
|---|---|
| **Data screening** | 299 → **285** clean cases: 4 duplicates, 6 cases with > 20 % missing and 4 straight-line (careless) responders removed |
| **Factor analysis** (22 items, PAF + direct oblimin) | **5 clean factors**, KMO = .838, Bartlett χ²(231) = 1840.38, p < .001; Cronbach's α = .76 – .88 |
| **Multiple regression** (DV: satisfaction) | **R² = .531**; Clinical communication (β = .54) and Empathy & respect (β = .39) are the only significant drivers; all assumptions met |
| **Logistic regression** (DV: would recommend) | Model 1: **68.9 %** correct, Nagelkerke R² = .242, AUC = .742. Model 2 (+ satisfaction & care rating): **72.4 %** correct, Nagelkerke R² = .292, AUC = .772 |

**In plain words:** how clearly staff communicate and how respectfully patients are treated explain over half of the variation in satisfaction. Facilities matter much less. For recommending the hospital, staff responsiveness and lower administrative burden also count. Day-surgery patients were the least likely to recommend (OR = 0.29 vs emergency admissions).

---

## 🔍 Analysis pipeline

```mermaid
flowchart LR
    A[Raw CSV<br/>299 × 39] --> B[1 · Data screening<br/>duplicates · missing data ·<br/>careless responders · outliers]
    B --> C[2 · Exploratory factor analysis<br/>22 items → 5 factors<br/>+ reliability]
    C --> D[3 · Stepwise multiple<br/>linear regression<br/>→ PatientSatisfaction]
    C --> E[4 · Hierarchical binary<br/>logistic regression<br/>→ WouldRecommend]
```

### 1. Data screening
- Exact duplicates removed (IDs 15, 108, 170, 222).
- Missing data: `FacilitySignage` dropped (36.6 % missing). Cases with more than 20 % missing were removed. An MCAR check was run with t-tests and chi-square.
- **Straight-line responders** (the same answer to all 22 items, including contradictory "frustration" items) were detected with a formal SD = 0 rule and removed.
- Impossible values set to missing: negative visit durations and out-of-range cost/wait values.
- Multivariate outliers: Mahalanobis D² on the five composites (critical χ²(5) = 20.515). None remained.

### 2. Exploratory factor analysis
Principal axis factoring with direct oblimin rotation. `StaffRatioPerception` was dropped because it had low communality and loaded alone on its own factor.

| Factor | Items | α |
|---|---|---|
| Clinical communication | 5 | .862 |
| Empathy & respect | 5 | .875 |
| Facilities & environment | 4 | .829 |
| Administrative burden | 4 | .775 |
| Staff responsiveness | 4 | .759 |

### 3. Multiple linear regression: PatientSatisfaction
Stepwise (PIN .05 / POUT .10), N = 283.

| Predictor | B | β | p | VIF |
|---|---|---|---|---|
| Clinical communication | 0.672 | .539 | < .001 | 1.05 |
| Empathy & respect | 0.511 | .389 | < .001 | 1.05 |

R² = .531, adj. R² = .528. Assumption checks:
- Durbin–Watson = 2.04
- Shapiro–Wilk p = .83
- Breusch–Pagan p ≈ .36
- RESET p ≈ .74
- Max Cook's D = .058

### 4. Hierarchical binary logistic regression: WouldRecommend
N = 283 (154 Yes / 129 No). Block 1 holds the five factors plus admission and insurance type. Block 2 adds satisfaction and the overall care rating.

| | Model 1 | Model 2 |
|---|---|---|
| Nagelkerke R² | .242 | .292 |
| Hosmer–Lemeshow p | .654 | .399 |
| Correct classification | 68.9 % | 72.4 % |
| AUC | .742 | .772 |

Significant odds ratios in Model 1:

| Predictor | OR |
|---|---|
| Clinical communication | 1.93 |
| Staff responsiveness | 1.64 |
| Empathy & respect | 1.52 |
| Administrative burden | 0.70 |
| Day surgery (vs emergency) | 0.29 |

In Model 2 the communication and empathy effects become non-significant once satisfaction is added. This suggests they work *through* satisfaction.

---

## 📈 Selected figures

| | |
|---|---|
| ![Scree plot](figures/Figure_2.1_Scree_plot.png) | ![ROC curves](figures/Figure_4.1_ROC_curves.png) |
| **Scree plot**: five factors retained | **ROC curves**: Model 1 vs Model 2 |
| ![Residuals](figures/Figure_3.1_Residual_histogram_PP.png) | ![Mahalanobis](figures/Figure_1.4_Mahalanobis.png) |
| **MLR residuals**: normality check | **Mahalanobis D²**: multivariate outliers |

All 9 figures are in [`figures/`](figures/).

---

## 📁 Repository structure

```
├── syntax/
│   └── MMDA_Corrected_Analysis.sps   # full analysis, raw CSV → every table
├── output/
│   ├── MMDA_Corrected_Output.pdf     # complete SPSS output (101 pages, labelled Output 1.1 … 4.x)
│   └── MMDA_Corrected_Output.spv     # same output, SPSS Viewer format
├── figures/                          # 9 diagnostic and result charts
└── data/                             # dataset not included (see data/README.md)
```

## ▶️ Reproduce

1. Put `Dataset 10.csv` in `data/`.
2. Open `syntax/MMDA_Corrected_Analysis.sps` in SPSS and edit the single `CD '…/output'` line to point to this repo's `output/` folder.
3. **Run → All.** The syntax writes the cleaned dataset (`.sav`), the `.spv` output and the PDF to `output/`.

---

## 👤 Author

**Bilal Zubairi**, AI / ML & Data Engineer · Kuala Lumpur, Malaysia
Group coursework, *Multivariate Methods for Data Analysis* (MSc, Asia Pacific University).
[LinkedIn](https://www.linkedin.com/in/<your-profile>) · [GitHub](https://github.com/bil21071)
