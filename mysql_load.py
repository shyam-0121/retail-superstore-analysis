import pandas as pd
from sqlalchemy import create_engine

#loading cleaned data

df = pd.read_csv("final_Superstore.csv")

#mysql connection
engine = create_engine(
    "mysql+mysqlconnector://root:shyam0104@localhost:3306/superstore_db"
)

#loading data into mysql
df.to_sql(
    name="superstore_sales",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data loaded into MySQL successfully")