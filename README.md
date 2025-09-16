# Breast Cancer Wisconsin Dataset Analysis

This project analyzes the Breast Cancer Wisconsin Diagnostic Dataset using R.  
The goal is to clean the dataset, perform descriptive statistics, and build predictive models to classify tumors as Benign or Malignant.

---

## Dataset
- Source: [UCI Machine Learning Repository](https://archive.ics.uci.edu/ml/datasets/Breast+Cancer+Wisconsin+(Original))  
- Rows: 699 samples  
- Features: 9 clinical attributes (e.g., clump thickness, cell size, chromatin)  
- Target: Tumor class → Benign or Malignant  

---

## Methods
1. **Data Cleaning**  
   - Handled missing values (`?` replaced with NA)  
   - Dropped irrelevant `ID` column  
   - Converted class labels (2 = Benign, 4 = Malignant)  

2. **Descriptive Statistics**  
   - Computed mean, median, standard deviation, minimum, maximum for each clinical feature  

3. **Classification Models**  
   - Logistic Regression (baseline classifier)  
   - Decision Tree (with visualization of splitting rules)  

4. **Evaluation**  
   - Train/Test split: 70/30  
   - Performance evaluated with confusion matrix (accuracy, sensitivity, specificity)  

---

## Results
- Logistic Regression achieved strong baseline accuracy  
- Decision Tree visualized interpretable rules for classification  
[Breast_Cancer copy.pdf](https://github.com/user-attachments/files/22354332/Breast_Cancer.copy.pdf)

