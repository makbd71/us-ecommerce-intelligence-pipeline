# US E-Commerce Intelligence Pipeline (2020)

## Project Goal

Build a clean, reliable database of U.S. e-commerce orders, then use SQL to find what drives sales and profit by customer segment, product and region.

**Status:** The cleaning, the database and the first segment analysis are done. The profit analysis and the dashboard are next (see Next Steps).

---

## Dataset

US E-commerce Record 2020 on Kaggle (`ammaraahmad/us-ecommerce-record-2020`): 3,312 order lines, 1,687 orders, 693 customers, 1,547 products, about $733K in sales.

---

## Tools

* Python (pandas) in Google Colab, for cleaning
* PostgreSQL, for the database and analysis
* GitHub, for version control

---

## Project Structure

* `data/raw`: original Kaggle file (unchanged)
* `data/cleaned`: the five cleaned tables (orders, order_items, customers, products, location)
* `notebooks`: the cleaning notebook
* `sql/01_create_tables.sql`: creates the tables with primary and foreign keys
* `sql/02_load_data.sql`: loads the cleaned CSV files
* `sql/analysis`: analysis queries
* `dashboard`, `reports`: empty for now, for the next steps

---

## Data Pipeline

1. **Extract:** Download the dataset from Kaggle with kagglehub.
2. **Transform (notebook):**
   * Clean the column names
   * Fix data types (dates read as day-month-year, postal codes keep their leading zero)
   * Check for missing values and duplicates
   * Add business columns: `profit_margin`, `is_loss`, `order_month`, `sales_per_unit`
3. **Split:** Save the cleaned data as five linked tables in `data/cleaned`.
4. **Load:** Create the tables in PostgreSQL and load the files.

---

## Database Design

* `orders` links to `customers` (customer_id) and `location` (postal_code)
* `order_items` links to `orders` (order_id) and `products` (product_id)

All five tables load with every foreign key matched.

---

## Data Quality Checks and Fixes

* **Order dates:** The raw file writes dates as day-month-year (23-09-20). The first version read them month-first, which put 631 of 1,687 orders (37%) in the wrong month. Fixed in the notebook and in `orders.csv`.
* **Postal codes:** 33 locations had lost their leading zero (02169 became 2169). Postal codes are now stored as text.
* **SQL totals:** The segment queries grouped by each line's sales and quantity, so a product showed up once per order line instead of once with a total. Fixed.

---

## Results So Far

**Consumer segment, top products by units sold:**

| Product | Units | Sales |
|---|---|---|
| Trav-L-File Heavy-Duty Shuttle II, Black | 25 | $1,011 |
| Memorex Micro Travel Drive 16 GB | 25 | $333 |
| Pressboard Covers with Storage Hooks | 24 | $53 |
| Samsung Galaxy Mega 6.3 | 23 | $8,568 |

**Home Office segment, top products by sales:**

| Product | Sales | Units |
|---|---|---|
| Canon imageCLASS 2200 Advanced Copier | $11,200 | 4 |
| Hewlett Packard LaserJet 3310 Copier | $3,840 | 8 |
| Polycom CX600 IP Phone | $3,599 | 12 |

**What this shows:**

* Consumer volume comes mostly from low-cost office supplies, while one phone brings in most of the sales among the top sellers.
* Home Office sales depend on a few expensive machines: 7 of the top 10 products by sales are copiers or printers, and the top copier sells almost 3 times as much as the next product.

---

## How to Run

1. Open the notebook in Google Colab and run all cells.
2. Create a PostgreSQL database: `createdb ecommerce`
3. From the repository root, run:
   * `psql -d ecommerce -f sql/01_create_tables.sql`
   * `psql -d ecommerce -f sql/02_load_data.sql`
4. Run the queries in `sql/analysis`.

---

## Next Steps

* Profit analysis: discount level vs. profit margin, loss-making products (620 of 3,312 order lines lose money), and profit by region and segment
* A Power BI dashboard and a short report with the findings

---

## Author

Mohammad Kabir
