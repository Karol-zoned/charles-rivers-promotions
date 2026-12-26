import pandas as pd
from pathlib import Path

def uses_lf_only(path):
    with open(path, "rb") as f:   # "rb" = read raw bytes, not text
        start = f.read(10000)     # the first 10,000 bytes are enough
    return b"\r\n" not in start   # no CR+LF found → LF-only file

DATA_DIR = Path(r"D:\promotion-sales-project\data_raw")
OUTPUT = Path(r"D:\promotion-sales-project\sql\02_load_raw.sql")

TABLES = [
    "Customer", "Item", "PriceList", "PriceListLine", "PromotionProgram",
    "SalesInvoice", "SalesInvoiceLine", "SalesReturn", "SalesReturnLine",
]

blocks = ["-- 02_load_raw.sql\n-- Generated from the CSV headers. Loads the original files into raw, all columns as text.\n"]

for table in TABLES:
    csv_path = DATA_DIR / f"{table}.csv"
    columns = pd.read_csv(csv_path, nrows=0).columns
    column_lines = ",\n".join(f"    [{c}] NVARCHAR(255)" for c in columns)
    row_term = ", ROWTERMINATOR = '0x0a'" if uses_lf_only(csv_path) else ""
    blocks.append(f"""
DROP TABLE IF EXISTS raw.{table};

CREATE TABLE raw.{table} (
{column_lines}
);

BULK INSERT raw.{table}
FROM '{csv_path}'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');
""")

OUTPUT.parent.mkdir(parents=True, exist_ok=True)
OUTPUT.write_text("\n".join(blocks), encoding="utf-8")
print(f"Written {OUTPUT}")

for table in TABLES:
    print(table, len(pd.read_csv(DATA_DIR / f"{table}.csv")))