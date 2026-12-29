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

@st.cache_data(ttl=60)
def load_latest_prices():
    with duckdb.connect(str(duck_file), read_only=True) as conn:
        return conn.execute("""
            SELECT *
            FROM analytics.mart_latest_prices
        """).df()

price_history = load_price_history()
latest_prices = load_latest_prices()

st.title("Rig Value Guide")
st.write("Hardware price tracking and analysis")

products = sorted(price_history["product_name"].unique())

selected_products = st.multiselect(
    "Select products",
    options=products,
    default=products
)

history_filtered = price_history[
    price_history["product_name"].isin(selected_products)
]

latest_filtered = latest_prices[
    latest_prices["product_name"].isin(selected_products)
]

st.subheader("Latest Prices")
st.dataframe(latest_filtered)

st.subheader("Historical Prices")
st.scatter_chart(
    history_filtered,
    x="observed_at",
    y="price",
    color="product_name"
)