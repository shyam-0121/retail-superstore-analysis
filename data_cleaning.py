import pandas as pd

df = pd.read_csv("Superstore_Clean.csv",encoding="latin1")

print(df.head())
print(df.info())
print(df.shape)

# converting date columns data-type right now they are object

df['order_date'] = pd.to_datetime(df['order_date'],errors='coerce')
df['ship_date'] = pd.to_datetime(df['ship_date'],errors='coerce')

print(df[['order_date','ship_date']].info())

#cleaning text columns hidden spaces issue

text_cols = df.select_dtypes(include='object').columns

for col in text_cols:
    df[col] = df[col].str.strip()
    

print(df[['sales','quantity','discount','profit']].describe())

#removing impossible values

df = df[df['quantity']>0]
df = df[df['sales']>=0]
df = df[df['discount'].between(0,1)]

#final data check

print(df.info())
print(df.shape)

#saving cleaning dataset

df.to_csv("final_Superstore.csv",index=False,encoding="utf-8")