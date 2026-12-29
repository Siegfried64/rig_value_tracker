import streamlit as st
import duckdb
from rig_value_guide.common import config as conf

cfg = conf.load_config()

duck_file = cfg["paths"]["duckdb"] / "dev.duckdb"

@st.cache_data(ttl=60)
def load_price_history():
    with duckdb.connect(str(duck_file), read_only=True) as conn:
        return conn.execute("""
            SELECT *
            FROM analytics.mart_price_history
        """).df()

df = load_price_history()

st.title("Rig Value Guide")
st.write("Hardware price tracking and analysis")

products = sorted(df["product_name"].unique())

selected_products = st.multiselect(
    "Select products",
    options=products,
    default=products
)

filtered_df = df[
    df["product_name"].isin(selected_products)
]

st.scatter_chart(
    filtered_df,
    x="observed_at",
    y="price",
    color="product_name"
)