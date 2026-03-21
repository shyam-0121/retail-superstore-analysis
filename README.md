# 🛒 Retail Chain Data Insights & Business Intelligence Dashboard

A complete end-to-end data analytics project on a retail superstore dataset — covering raw data ingestion, Python-based cleaning, MySQL storage, and an interactive Power BI dashboard.

---

## 📌 Project Overview

This project analyses sales, profit, and operational data across product categories and regions for a US retail chain. The goal was to uncover business performance trends, identify underperforming segments, and present insights through a professional BI dashboard.

**Dataset:** 9,994 orders | 21 columns | 4 regions | 3 product categories

---

## 🛠️ Tools & Technologies

| Layer | Tool |
|---|---|
| Data Cleaning | Python (Pandas) |
| Database | MySQL + SQLAlchemy |
| Visualisation | Power BI |
| IDE | VS Code / Jupyter Notebook |

---

## 📁 Project Structure

```
retail-superstore-analysis/
│
├── data/
│   ├── Sample_Superstore_Raw.csv       # Original raw dataset
│   ├── Superstore_Clean.csv            # After initial formatting
│   └── final_Superstore.csv            # Final cleaned dataset (loaded to MySQL)
│
├── scripts/
│   ├── data_cleaning.py                # Data cleaning pipeline
│   └── mysql_load.py                   # MySQL ingestion script
│
├── dashboard/
│   └── Superstore.pbix                 # Power BI dashboard file
│
└── README.md
```

---

## 🔄 Project Workflow

```
Raw CSV → Python Cleaning → final_Superstore.csv → MySQL → Power BI Dashboard
```

### Step 1 — Data Cleaning (`data_cleaning.py`)
- Converted `order_date` and `ship_date` from object to `datetime` format
- Stripped hidden whitespace from all text columns
- Removed impossible values: `quantity <= 0`, `sales < 0`, `discount` outside 0–1 range
- Final dataset: **9,994 rows × 21 columns**

### Step 2 — MySQL Load (`mysql_load.py`)
- Connected to local MySQL instance using SQLAlchemy
- Loaded cleaned data into `superstore_db.superstore_sales` table
- Used `if_exists="replace"` for reproducibility

### Step 3 — Power BI Dashboard
- Built KPIs for sales growth, profit margins, and regional performance
- Visualised category-level and sub-category-level trends
- Regional breakdown across South, West, Central, and East

---

## 📊 Key Findings

- **Average order value:** $229.86 | **Average profit per order:** $28.66
- **Discount range:** 0%–80% — heavy discounting (>40%) correlates with negative profit
- **Sales range:** $0.44 – $22,638 indicating a wide mix of order sizes
- **3 categories:** Furniture, Office Supplies, Technology
- **4 regions:** South, West, Central, East

---

## ▶️ How to Run

### 1. Clone the repo
```bash
git clone https://github.com/YOUR_USERNAME/retail-superstore-analysis.git
cd retail-superstore-analysis
```

### 2. Install dependencies
```bash
pip install pandas sqlalchemy mysql-connector-python
```

### 3. Run data cleaning
```bash
python scripts/data_cleaning.py
```

### 4. Set up MySQL
- Create a database called `superstore_db` in MySQL
- Update credentials in `mysql_load.py` if needed
- Run:
```bash
python scripts/mysql_load.py
```

### 5. Open the dashboard
- Open `dashboard/Superstore.pbix` in Power BI Desktop

---

## 👤 Author

**Ghanashyam Kumbhar**  
BCA Final Year | Shivaji University, Kolhapur  
📧 shyamkumbhar9816@gmail.com  
🔗 [LinkedIn](https://www.linkedin.com/in/shyamkumbhar01)
