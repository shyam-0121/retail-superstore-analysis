import pandas as pd
from sqlalchemy import create_engine
from getpass import getpass
from urllib.parse import quote_plus

# loading cleaned data
df = pd.read_csv("final_Superstore.csv")

# mysql connection (password is typed at run time, not saved here)
password = quote_plus(getpass("MySQL password: "))
engine = create_engine(
    f"mysql+mysqlconnector://root:{password}@localhost:3306/superstore_db"
)

# loading data into mysql
df.to_sql(
    name="superstore_sales",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data loaded into MySQL successfully")