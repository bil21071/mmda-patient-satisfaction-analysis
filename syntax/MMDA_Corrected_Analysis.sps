* Encoding: UTF-8.
* =====================================================================.
* MMDA Dataset 10 - CORRECTED end-to-end analysis syntax.
* Starts from the raw file "Dataset 10.csv" so every step is reproducible.
* HOW TO RUN: put "Dataset 10.csv" in the repo's data/ folder, edit the ONE
* path on the CD line below to the output/ folder of this repo, then Run > All.
* Uses base SPSS only (no Missing Values module needed).
* Sample flow: 299 raw -> 295 (4 duplicates) -> 289 (6 cases >20% missing).
* then 285 after removing 4 straight-line responders = final analysis sample.
* =====================================================================.
* >>> EDIT THIS LINE: full path to this repo's output/ folder <<<.
CD '/path/to/mmda-patient-satisfaction-analysis/output'.
OUTPUT NEW NAME=MMDA_Corrected.

GET DATA /TYPE=TXT
  /FILE='../data/Dataset 10.csv'
  /ENCODING='UTF8'
  /DELCASE=LINE /DELIMITERS="," /QUALIFIER='"' /ARRANGEMENT=DELIMITED
  /FIRSTCASE=2 /DATATYPEMIN PERCENTAGE=95.0
  /VARIABLES=
  ID F8.0 DoctorExplanation F8.2 NurseListening F8.2 TreatmentClarity F8.2
  QuestionOpportunity F8.2 DischargeInstructions F8.2 CallButtonResponse F8.2
  PainAttention F8.2 StaffPromptness F8.2 TestResultSpeed F8.2 RoomCleanliness F8.2
  WardQuietness F8.2 EquipmentModernity F8.2 MealQuality F8.2 FacilitySignage F8.2
  StaffCourtesy F8.2 DignityRespect F8.2 EmotionalReassurance F8.2 FamilyInvolvement F8.2
  CulturalSensitivity F8.2 WaitingTimeFrustration F8.2 BillingConfusion F8.2
  AppointmentDifficulty F8.2 PaperworkLoad F8.2 PatientSatisfaction F8.2 Gender F8.0
  AgeGroup F8.0 AdmissionType F8.0 InsuranceType F8.0 LengthOfStayDays F8.2
  WaitTimeMinutes F8.2 NumConsultations F8.2 OutOfPocketCost F8.2 PriorAdmissions F8.2
  StaffRatioPerception F8.2 FollowUpContacts F8.2 TotalVisitMinutes F8.2
  OverallCareRating F8.2 WouldRecommend F8.0.
DATASET NAME Main WINDOW=FRONT.
VALUE LABELS Gender 1 'Male' 2 'Female'
  /AgeGroup 1 '18-29' 2 '30-44' 3 '45-59' 4 '60-74' 5 '75+'
  /AdmissionType 1 'Emergency' 2 'Elective' 3 'Day surgery'
  /InsuranceType 1 'Public' 2 'Private' 3 'Self-pay'
  /WouldRecommend 0 'No' 1 'Yes'.
VARIABLE LEVEL Gender AgeGroup AdmissionType InsuranceType WouldRecommend (NOMINAL).

* =====================================================================.
* SECTION 1(a): DUPLICATES + PRELIMINARY EXAMINATION.
* A case is a duplicate only if it matches another case on ALL 39 variables.
* =====================================================================.
* MATCH FILES cannot use keys containing missing values, so build one string key.
* from all 39 values (missing values become blanks inside the key).
STRING DupKey (A700).
DO REPEAT v = ID TO WouldRecommend.
COMPUTE DupKey = CONCAT(RTRIM(DupKey), '|', LTRIM(STRING(v, F12.2))).
END REPEAT.
SORT CASES BY DupKey.
MATCH FILES /FILE=* /BY DupKey /FIRST=PrimaryFlag.
VARIABLE LABELS PrimaryFlag 'First of each set of identical cases'.
VALUE LABELS PrimaryFlag 0 'Duplicate case' 1 'Primary case'.
EXECUTE.
TITLE 'Output 1.1 Duplicate cases'.
FREQUENCIES VARIABLES=PrimaryFlag.
TEMPORARY.
SELECT IF (PrimaryFlag = 0).
LIST VARIABLES=ID DoctorExplanation NurseListening PatientSatisfaction WouldRecommend.
SELECT IF (PrimaryFlag = 1).
EXECUTE.
DELETE VARIABLES DupKey.
SORT CASES BY ID.

TITLE 'Output 1.2 Categorical variables'.
FREQUENCIES VARIABLES=Gender AgeGroup AdmissionType InsuranceType WouldRecommend
  /BARCHART FREQ /ORDER=ANALYSIS.
TITLE 'Output 1.3 Metric variables'.
DESCRIPTIVES VARIABLES=DoctorExplanation TO PatientSatisfaction LengthOfStayDays TO OverallCareRating
  /STATISTICS=MEAN STDDEV MIN MAX SKEWNESS KURTOSIS.

* =====================================================================.
* SECTION 1(b): MISSING DATA.
* Per-variable and per-case missing data.
* =====================================================================.
* Percent missing per variable: the mean of a 0/100 missing indicator is the % missing.
* (Base SPSS only; the Missing Values module is not licensed on this machine).
COMPUTE M_DoctorExplanation = 100 * MISSING(DoctorExplanation).
COMPUTE M_NurseListening = 100 * MISSING(NurseListening).
COMPUTE M_TreatmentClarity = 100 * MISSING(TreatmentClarity).
COMPUTE M_QuestionOpportunity = 100 * MISSING(QuestionOpportunity).
COMPUTE M_DischargeInstructions = 100 * MISSING(DischargeInstructions).
COMPUTE M_CallButtonResponse = 100 * MISSING(CallButtonResponse).
COMPUTE M_PainAttention = 100 * MISSING(PainAttention).
COMPUTE M_StaffPromptness = 100 * MISSING(StaffPromptness).
COMPUTE M_TestResultSpeed = 100 * MISSING(TestResultSpeed).
COMPUTE M_RoomCleanliness = 100 * MISSING(RoomCleanliness).
COMPUTE M_WardQuietness = 100 * MISSING(WardQuietness).
COMPUTE M_EquipmentModernity = 100 * MISSING(EquipmentModernity).
COMPUTE M_MealQuality = 100 * MISSING(MealQuality).
COMPUTE M_FacilitySignage = 100 * MISSING(FacilitySignage).
COMPUTE M_StaffCourtesy = 100 * MISSING(StaffCourtesy).
COMPUTE M_DignityRespect = 100 * MISSING(DignityRespect).
COMPUTE M_EmotionalReassurance = 100 * MISSING(EmotionalReassurance).
COMPUTE M_FamilyInvolvement = 100 * MISSING(FamilyInvolvement).
COMPUTE M_CulturalSensitivity = 100 * MISSING(CulturalSensitivity).
COMPUTE M_WaitingTimeFrustration = 100 * MISSING(WaitingTimeFrustration).
COMPUTE M_BillingConfusion = 100 * MISSING(BillingConfusion).
COMPUTE M_AppointmentDifficulty = 100 * MISSING(AppointmentDifficulty).
COMPUTE M_PaperworkLoad = 100 * MISSING(PaperworkLoad).
COMPUTE M_PatientSatisfaction = 100 * MISSING(PatientSatisfaction).
COMPUTE M_Gender = 100 * MISSING(Gender).
COMPUTE M_AgeGroup = 100 * MISSING(AgeGroup).
COMPUTE M_AdmissionType = 100 * MISSING(AdmissionType).
COMPUTE M_InsuranceType = 100 * MISSING(InsuranceType).
COMPUTE M_LengthOfStayDays = 100 * MISSING(LengthOfStayDays).
COMPUTE M_WaitTimeMinutes = 100 * MISSING(WaitTimeMinutes).
COMPUTE M_NumConsultations = 100 * MISSING(NumConsultations).
COMPUTE M_OutOfPocketCost = 100 * MISSING(OutOfPocketCost).
COMPUTE M_PriorAdmissions = 100 * MISSING(PriorAdmissions).
COMPUTE M_StaffRatioPerception = 100 * MISSING(StaffRatioPerception).
COMPUTE M_FollowUpContacts = 100 * MISSING(FollowUpContacts).
COMPUTE M_TotalVisitMinutes = 100 * MISSING(TotalVisitMinutes).
COMPUTE M_OverallCareRating = 100 * MISSING(OverallCareRating).
COMPUTE M_WouldRecommend = 100 * MISSING(WouldRecommend).
EXECUTE.
TITLE 'Output 1.4 Percent missing per variable'.
DESCRIPTIVES VARIABLES=M_DoctorExplanation TO M_WouldRecommend /STATISTICS=MEAN /SORT=MEAN(D).
DELETE VARIABLES M_DoctorExplanation TO M_WouldRecommend.
DELETE VARIABLES FacilitySignage.

* Per-case missingness over the 37 remaining analysis variables (ID excluded).
COMPUTE MissingCount = NMISS(DoctorExplanation TO WouldRecommend).
COMPUTE MissingPct = MissingCount / 37 * 100.
VARIABLE LABELS MissingCount 'Missing values per case (of 37)' MissingPct 'Percent missing per case'.
EXECUTE.
TITLE 'Output 1.5 Missing data per case'.
FREQUENCIES VARIABLES=MissingCount /BARCHART FREQ.
TEMPORARY.
SELECT IF (MissingPct > 20).
LIST VARIABLES=ID MissingCount MissingPct.

* =====================================================================.
* SECTION 1(c-i): CARELESS (STRAIGHT-LINE) RESPONDERS.
* Identical answer on every one of the 22 attitude items, including the.
* administrative-burden items where 7 = maximum frustration.
* =====================================================================.
COMPUTE ItemSD = SD(DoctorExplanation, NurseListening, TreatmentClarity, QuestionOpportunity,
    DischargeInstructions, CallButtonResponse, PainAttention, StaffPromptness, TestResultSpeed,
    RoomCleanliness, WardQuietness, EquipmentModernity, MealQuality, StaffCourtesy, DignityRespect,
    EmotionalReassurance, FamilyInvolvement, CulturalSensitivity, WaitingTimeFrustration,
    BillingConfusion, AppointmentDifficulty, PaperworkLoad).
COMPUTE ItemN = NVALID(DoctorExplanation, NurseListening, TreatmentClarity, QuestionOpportunity,
    DischargeInstructions, CallButtonResponse, PainAttention, StaffPromptness, TestResultSpeed,
    RoomCleanliness, WardQuietness, EquipmentModernity, MealQuality, StaffCourtesy, DignityRespect,
    EmotionalReassurance, FamilyInvolvement, CulturalSensitivity, WaitingTimeFrustration,
    BillingConfusion, AppointmentDifficulty, PaperworkLoad).
COMPUTE StraightLine = (ItemSD = 0 AND ItemN >= 20).
VARIABLE LABELS StraightLine 'Identical answer on all 22 items (careless responding)'.
EXECUTE.
TITLE 'Output 1.6 Straight-line responders'.
TEMPORARY.
SELECT IF (StraightLine = 1).
LIST VARIABLES=ID ItemSD ItemN WaitingTimeFrustration BillingConfusion PatientSatisfaction WouldRecommend.

* Physically remove excluded cases so every later procedure uses the same N.
SELECT IF (MissingPct <= 20 AND StraightLine = 0).
EXECUTE.
TITLE 'Output 1.7 Final analysis sample'.
DESCRIPTIVES VARIABLES=ID /STATISTICS=MIN MAX.

* =====================================================================.
* SECTION 1(c-ii): IMPOSSIBLE / OUT-OF-RANGE VALUES -> system missing.
* (None of these variables enters the FA/MLR/BLR models.).
* =====================================================================.
COMPUTE RangeFlag = 0.
IF (OutOfPocketCost > 5500 OR WaitTimeMinutes > 320 OR TotalVisitMinutes > 390
    OR TotalVisitMinutes < 0) RangeFlag = 1.
EXECUTE.
TITLE 'Output 1.8 Out-of-range values'.
FREQUENCIES VARIABLES=RangeFlag.
IF (OutOfPocketCost > 5500) OutOfPocketCost = $SYSMIS.
IF (WaitTimeMinutes > 320) WaitTimeMinutes = $SYSMIS.
IF (TotalVisitMinutes > 390 OR TotalVisitMinutes < 0) TotalVisitMinutes = $SYSMIS.
EXECUTE.
SAVE OUTFILE='Dataset10_Clean285.sav' /COMPRESSED.

* =====================================================================.
* SECTION 1(b) cont.: MCAR CHECK WITHOUT THE MISSING VALUES MODULE.
* Compare cases with and without a missing CulturalSensitivity value on the other variables.
* CulturalSensitivity is the only item above 5% missing.
* Non-significant differences support treating the data as missing completely at random.
* =====================================================================.
COMPUTE CS_Missing = MISSING(CulturalSensitivity).
VALUE LABELS CS_Missing 0 'CulturalSensitivity present' 1 'CulturalSensitivity missing'.
TITLE 'Output 1.9 MCAR check (t-tests and chi-square)'.
T-TEST GROUPS=CS_Missing(0 1)
  /VARIABLES=StaffCourtesy DignityRespect EmotionalReassurance FamilyInvolvement
    DoctorExplanation CallButtonResponse RoomCleanliness WaitingTimeFrustration
    PatientSatisfaction OverallCareRating LengthOfStayDays
  /CRITERIA=CI(.95).
CROSSTABS /TABLES=CS_Missing BY WouldRecommend Gender AdmissionType InsuranceType
  /STATISTICS=CHISQ /CELLS=COUNT ROW.
COUNT ItemMiss = DoctorExplanation TO PaperworkLoad (SYSMIS).
TITLE 'Output 1.9b Cases with at least one missing item'.
FREQUENCIES VARIABLES=ItemMiss.

* =====================================================================.
* SECTION 1(c-iii): UNIVARIATE + MULTIVARIATE OUTLIERS.
* =====================================================================.
DESCRIPTIVES VARIABLES=LengthOfStayDays WaitTimeMinutes NumConsultations OutOfPocketCost
    PriorAdmissions StaffRatioPerception FollowUpContacts TotalVisitMinutes OverallCareRating
    PatientSatisfaction /SAVE /STATISTICS=MEAN STDDEV MIN MAX.
COUNT UniOut = ZLengthOfStayDays ZWaitTimeMinutes ZNumConsultations ZOutOfPocketCost
    ZPriorAdmissions ZStaffRatioPerception ZFollowUpContacts ZTotalVisitMinutes
    ZOverallCareRating ZPatientSatisfaction (3.29 THRU HI, LO THRU -3.29).
VARIABLE LABELS UniOut 'Number of |z| > 3.29 values in the case'.
TITLE 'Output 1.10 Univariate outliers'.
FREQUENCIES VARIABLES=UniOut.
EXAMINE VARIABLES=LengthOfStayDays WaitTimeMinutes OutOfPocketCost OverallCareRating PatientSatisfaction
  /ID=ID /PLOT BOXPLOT HISTOGRAM /STATISTICS DESCRIPTIVES EXTREME /MISSING PAIRWISE /NOTOTAL.

* Factor-based composites: person-mean of the available items (at least 4 of 5 or 3 of 4).
COMPUTE ClinicalComm   = MEAN.4(DoctorExplanation, NurseListening, TreatmentClarity, QuestionOpportunity, DischargeInstructions).
COMPUTE StaffResponse  = MEAN.3(CallButtonResponse, PainAttention, StaffPromptness, TestResultSpeed).
COMPUTE FacilitiesEnv  = MEAN.3(RoomCleanliness, WardQuietness, EquipmentModernity, MealQuality).
COMPUTE EmpathyRespect = MEAN.4(StaffCourtesy, DignityRespect, EmotionalReassurance, FamilyInvolvement, CulturalSensitivity).
COMPUTE AdminBurden    = MEAN.3(WaitingTimeFrustration, BillingConfusion, AppointmentDifficulty, PaperworkLoad).
VARIABLE LABELS ClinicalComm 'Clinical communication' StaffResponse 'Staff responsiveness'
  FacilitiesEnv 'Facilities and environment' EmpathyRespect 'Empathy and respect'
  AdminBurden 'Administrative burden'.
EXECUTE.

* Mahalanobis D2 on the five composites actually analysed. Critical chi-sq(5, p<.001) = 20.515.
REGRESSION /MISSING LISTWISE /DEPENDENT ID
  /METHOD=ENTER ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse
  /SAVE MAHAL(MAH_Comp).
COMPUTE MahOut = (MAH_Comp > 20.515).
EXECUTE.
TITLE 'Output 1.11 Multivariate outliers'.
FREQUENCIES VARIABLES=MahOut.
DESCRIPTIVES VARIABLES=MAH_Comp /STATISTICS=MEAN MAX.
EXAMINE VARIABLES=ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse
  /ID=ID /PLOT BOXPLOT /STATISTICS DESCRIPTIVES /NOTOTAL.

* =====================================================================.
* SECTION 2: EXPLORATORY FACTOR ANALYSIS (PAF + direct oblimin).
* Run 1: 23 candidate items incl. StaffRatioPerception (shows why it is dropped).
* Run 2: final 22 items, 5 factors, ALL loadings shown (proves no cross-loadings).
* =====================================================================.
TITLE 'Output 2.1 EFA run 1 (23 items)'.
FACTOR
  /VARIABLES DoctorExplanation NurseListening TreatmentClarity QuestionOpportunity
    DischargeInstructions CallButtonResponse PainAttention StaffPromptness TestResultSpeed
    RoomCleanliness WardQuietness EquipmentModernity MealQuality StaffCourtesy DignityRespect
    EmotionalReassurance FamilyInvolvement CulturalSensitivity WaitingTimeFrustration
    BillingConfusion AppointmentDifficulty PaperworkLoad StaffRatioPerception
  /MISSING PAIRWISE
  /PRINT INITIAL KMO EXTRACTION ROTATION
  /FORMAT SORT BLANK(.30)
  /CRITERIA MINEIGEN(1) ITERATE(50)
  /EXTRACTION PAF
  /CRITERIA ITERATE(50) DELTA(0)
  /ROTATION OBLIMIN.

TITLE 'Output 2.2 EFA run 2 (22 items)'.
FACTOR
  /VARIABLES DoctorExplanation NurseListening TreatmentClarity QuestionOpportunity
    DischargeInstructions CallButtonResponse PainAttention StaffPromptness TestResultSpeed
    RoomCleanliness WardQuietness EquipmentModernity MealQuality StaffCourtesy DignityRespect
    EmotionalReassurance FamilyInvolvement CulturalSensitivity WaitingTimeFrustration
    BillingConfusion AppointmentDifficulty PaperworkLoad
  /MISSING PAIRWISE
  /PRINT UNIVARIATE INITIAL KMO AIC EXTRACTION ROTATION
  /FORMAT SORT
  /PLOT EIGEN
  /CRITERIA MINEIGEN(1) ITERATE(50)
  /EXTRACTION PAF
  /CRITERIA ITERATE(50) DELTA(0)
  /ROTATION OBLIMIN.

* 2(d) Reliability of each factor.
TITLE 'Output 2.3 Alpha Clinical communication'.
RELIABILITY /VARIABLES=DoctorExplanation NurseListening TreatmentClarity QuestionOpportunity DischargeInstructions
  /SCALE('Clinical communication') ALL /MODEL=ALPHA /STATISTICS=DESCRIPTIVE /SUMMARY=TOTAL.
TITLE 'Output 2.4 Alpha Empathy and respect'.
RELIABILITY /VARIABLES=StaffCourtesy DignityRespect EmotionalReassurance FamilyInvolvement CulturalSensitivity
  /SCALE('Empathy and respect') ALL /MODEL=ALPHA /STATISTICS=DESCRIPTIVE /SUMMARY=TOTAL.
TITLE 'Output 2.5 Alpha Facilities'.
RELIABILITY /VARIABLES=RoomCleanliness WardQuietness EquipmentModernity MealQuality
  /SCALE('Facilities and environment') ALL /MODEL=ALPHA /STATISTICS=DESCRIPTIVE /SUMMARY=TOTAL.
TITLE 'Output 2.6 Alpha Staff responsiveness'.
RELIABILITY /VARIABLES=CallButtonResponse PainAttention StaffPromptness TestResultSpeed
  /SCALE('Staff responsiveness') ALL /MODEL=ALPHA /STATISTICS=DESCRIPTIVE /SUMMARY=TOTAL.
TITLE 'Output 2.7 Alpha Administrative burden'.
RELIABILITY /VARIABLES=WaitingTimeFrustration BillingConfusion AppointmentDifficulty PaperworkLoad
  /SCALE('Administrative burden') ALL /MODEL=ALPHA /STATISTICS=DESCRIPTIVE /SUMMARY=TOTAL.

* =====================================================================.
* SECTION 3: STEPWISE MULTIPLE LINEAR REGRESSION.
* =====================================================================.
TITLE 'Output 3.1 Stepwise MLR'.
REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS CI(95) R ANOVA COLLIN TOL CHANGE ZPP
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN
  /DEPENDENT PatientSatisfaction
  /METHOD=STEPWISE ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse
  /PARTIALPLOT ALL
  /SCATTERPLOT=(*ZRESID ,*ZPRED)
  /RESIDUALS DURBIN HISTOGRAM(ZRESID) NORMPROB(ZRESID)
  /CASEWISE PLOT(ZRESID) OUTLIERS(3)
  /SAVE ZPRED(MLR_ZPred) ZRESID(MLR_ZRes) COOK(MLR_Cook) LEVER(MLR_Lev).
TITLE 'Output 3.2 Residual normality'.
EXAMINE VARIABLES=MLR_ZRes /PLOT NPPLOT HISTOGRAM /STATISTICS DESCRIPTIVES.
DESCRIPTIVES VARIABLES=MLR_Cook MLR_Lev /STATISTICS=MEAN MAX.

* =====================================================================.
* SECTION 4: BINARY LOGISTIC REGRESSION (hierarchical).
* Block 1 = experience drivers + admission/insurance; Block 2 = global evaluations.
* Reference categories: Emergency admission, Public insurance.
* =====================================================================.
* Same cases in every BLR run: those with a valid PatientSatisfaction.
COMPUTE BLRcase = NOT MISSING(PatientSatisfaction).
FILTER BY BLRcase.
TITLE 'Output 4.1 BLR Model 1'.
LOGISTIC REGRESSION VARIABLES WouldRecommend
  /METHOD=ENTER ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse AdmissionType InsuranceType
  /CONTRAST (AdmissionType)=Indicator(1)
  /CONTRAST (InsuranceType)=Indicator(1)
  /SAVE=PRED(PRE_M1)
  /CLASSPLOT
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).
TITLE 'Output 4.2 BLR Model 1 + Block 2'.
LOGISTIC REGRESSION VARIABLES WouldRecommend
  /METHOD=ENTER ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse AdmissionType InsuranceType
  /METHOD=ENTER PatientSatisfaction OverallCareRating
  /CONTRAST (AdmissionType)=Indicator(1)
  /CONTRAST (InsuranceType)=Indicator(1)
  /SAVE=PRED(PRE_M2)
  /CLASSPLOT
  /PRINT=GOODFIT CI(95)
  /CRITERIA=PIN(0.05) POUT(0.10) ITERATE(20) CUT(0.5).

TITLE 'Output 4.3 ROC curves'.
ROC PRE_M1 PRE_M2 BY WouldRecommend (1)
  /PLOT=CURVE(REFERENCE)
  /PRINT=SE
  /CRITERIA=CUTOFF(INCLUDE) TESTPOS(LARGE) DISTRIBUTION(FREE) CI(95)
  /MISSING=EXCLUDE.

* Assumption checks: linearity of the logit (Box-Tidwell) and multicollinearity.
COMPUTE CC_ln = ClinicalComm * LN(ClinicalComm).
COMPUTE ER_ln = EmpathyRespect * LN(EmpathyRespect).
COMPUTE AB_ln = AdminBurden * LN(AdminBurden).
COMPUTE FE_ln = FacilitiesEnv * LN(FacilitiesEnv).
COMPUTE SR_ln = StaffResponse * LN(StaffResponse).
EXECUTE.
TITLE 'Output 4.4 Box-Tidwell linearity of logit'.
LOGISTIC REGRESSION VARIABLES WouldRecommend
  /METHOD=ENTER ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse
     CC_ln ER_ln AB_ln FE_ln SR_ln
  /CRITERIA=ITERATE(20).
TITLE 'Output 4.5 BLR multicollinearity'.
REGRESSION /MISSING LISTWISE /STATISTICS COLLIN TOL /DEPENDENT WouldRecommend
  /METHOD=ENTER ClinicalComm EmpathyRespect AdminBurden FacilitiesEnv StaffResponse
     PatientSatisfaction OverallCareRating.
FILTER OFF.

SAVE OUTFILE='Dataset10_FINAL_Corrected.sav' /COMPRESSED.
OUTPUT SAVE OUTFILE='MMDA_Corrected_Output.spv'.
OUTPUT EXPORT /CONTENTS EXPORT=VISIBLE LAYERS=VISIBLE MODELVIEWS=PRINTSETTING
  /PDF DOCUMENTFILE='MMDA_Corrected_Output.pdf' EMBEDBOOKMARKS=YES EMBEDFONTS=YES.
