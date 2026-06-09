import pandas as pd

customers = pd.read_csv("../data/customers.csv")
orders = pd.read_csv("../data/orders.csv", parse_dates=["order_date"])
items = pd.read_csv("../data/order_items.csv")
customer_summary = orders.groupby("customer_id").agg(order_count=("order_id", "count"), revenue=("order_value", "sum"))
print("Total Revenue:", round(orders["order_value"].sum(), 2))
print("Repeat Purchase Rate:", round((customer_summary["order_count"] > 1).mean() * 100, 2), "%")
print("\nRevenue by Category")
print(items.groupby("category")["revenue"].sum().sort_values(ascending=False))
