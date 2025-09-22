import pandas as pd, numpy as np, os
os.makedirs('data/synthetic', exist_ok=True)
n=1200
df = pd.DataFrame({
    'Total_Cost': np.random.gamma(3, 2000, size=n),
    'Length_Of_Stay': np.random.randint(1,20,size=n),
    'Age': np.random.randint(18,90,size=n),
    'Procedure_Type': np.random.choice(['Surgery','Therapy','Diagnostics','Medication'], size=n)
})
df.to_csv('data/synthetic/hospital_costs.csv', index=False)
print('Wrote data/synthetic/hospital_costs.csv')