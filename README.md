Employee Attrition Analysis

Goal: Understand and predict employee turnover using HR analytics data, and identify the key factors driving resignation.

Overview:-
This project analyzes an HR dataset (IBM HR Analytics, 1,470 employees) to uncover what drives employee attrition and builds a predictive model to flag at-risk employees. The analysis spans SQL exploration, Python-based data cleaning and machine learning, and an interactive Power BI dashboard for HR stakeholders.

Approach:-
- SQL (MySQL): Explored attrition patterns by department, overtime, and income
- Python: Cleaned data, encoded features, performed EDA, and trained two classification models (Logistic Regression vs Random Forest)
- Power BI: Built a KPI dashboard tracking attrition rate, overtime impact, and department-level risk

Key Findings:-
- Employees working overtime have ~3x higher attrition (30.5% vs 10.4%)
- Sales department has the highest attrition rate (20.6%), independent of overtime effects
- Employees who leave earn less on average than those who stay, with the gap widest in HR
- Logistic Regression was selected as the final model — it catches 62% of actual leavers vs. 28% for Random Forest, prioritizing recall over raw accuracy since missing a real leaver costs more than a false alarm

Tech Stack:-
SQL (MySQL), Python (pandas, scikit-learn, matplotlib, seaborn), Power BI, Jupyter Notebook

Files:-
- Employee_Attrition_Analysis.sql — SQL exploration queries
- project_1.ipynb — full data pipeline (cleaning, EDA, modeling)
- IBM_HR_Analytics.csv — raw dataset
- Employee_Attrition_Dashboard.pbix — Power BI dashboard
- Employee_Attrition_Insights.pptx — findings and recommendations
