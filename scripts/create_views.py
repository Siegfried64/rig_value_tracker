from pathlib import Path
import duckdb
from rig_value_guide.common import config as conf

cfg = conf.load_config()

# database file
duck_file = cfg["paths"]["duckdb"] / "dev.duckdb"

# raw extracted data
sql_vars = {
    "raw_newegg_path": str(cfg["paths"]["raw_extract"] / "newegg" / "*.parquet")
}

# sql logic files
sql_path = cfg["paths"]["sql_raw"] / "raw_products.sql"

# sql variables
sql = sql_path.read_text()
sql = sql.format(**sql_vars)



# connect to database and execute sql files
with duckdb.connect(str(duck_file)) as con:
    con.execute(sql)
