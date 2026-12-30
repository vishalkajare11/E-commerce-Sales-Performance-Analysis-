
# ==========================================
# 4. CUSTOMER ANALYSIS
# ==========================================

print("\n========== CUSTOMER ANALYSIS ==========")

# Find each customer's first-ever order date
first_order_dates = (
    orders.dropna(subset=[customer_id, date_col])
    .groupby(customer_id)[date_col]
    .min()
)

# Map first order date to analysis orders
analysis_orders["First_Order_Date"] = (
    analysis_orders[customer_id].map(first_order_dates)
)

# Classify customers based on their order dates
analysis_orders["Customer_Type"] = np.where(
    analysis_orders[date_col].isna(),
    "Unknown",
    np.where(
        analysis_orders[date_col] == analysis_orders["First_Order_Date"],
        "New",
        "Repeat"
    )
)

# Customer-level analysis
customer_analysis = (
    analysis_orders.groupby(customer_id)
    .agg(
        Total_Orders=(order_id, "nunique"),
        Total_Revenue=("analysis_revenue", "sum"),
        Total_Quantity=("analysis_quantity", "sum"),
        First_Order_Date=("First_Order_Date", "min")
    )
    .reset_index()
)

# Determine customer type from first order date
customer_analysis["Customer_Type"] = np.where(
    customer_analysis[customer_id].map(first_order_dates).notna(),
    "New",
    "Unknown"
)

# A customer is Repeat if they have an order on a later date
repeat_customers = (
    analysis_orders[
        analysis_orders["Customer_Type"] == "Repeat"
    ][customer_id]
    .unique()
)

customer_analysis.loc[
    customer_analysis[customer_id].isin(repeat_customers),
    "Customer_Type"
] = "Repeat"

total_customers = len(customer_analysis)

new = (customer_analysis["Customer_Type"] == "New").sum()
repeat = (customer_analysis["Customer_Type"] == "Repeat").sum()

one_time = new

one_time_pct = (
    one_time / total_customers * 100
    if total_customers else 0
)

repeat_pct = (
    repeat / total_customers * 100
    if total_customers else 0
)

avg_orders = (
    customer_analysis["Total_Orders"].mean()
    if total_customers else 0
)

avg_customer_spend = (
    customer_analysis["Total_Revenue"].mean()
    if total_customers else 0
)

print("Active customers:", total_customers)
print("New customers:", new)
print("Repeat customers:", repeat)
print("New customer %:", round(one_time_pct, 2))
print("Repeat customer %:", round(repeat_pct, 2))
print("Average orders/customer:", round(avg_orders, 2))
print("Average customer revenue:", round(avg_customer_spend, 2))

top_customers = customer_analysis.sort_values(
    "Total_Revenue", ascending=False
).head(10)

# Add customer master information
if customer_key:
    customer_master = customers.dropna(
        subset=[customer_key]
    ).drop_duplicates(customer_key)

    customer_analysis = customer_analysis.merge(
        customer_master,
        left_on=customer_id,
        right_on=customer_key,
        how="left",
        suffixes=("", "_master")
    )

# Segment analysis
segment_col = get_col(
    customer_analysis, "customer_tier", "age_group"
)

segment_analysis = pd.DataFrame()

if segment_col:
    segment_analysis = (
        customer_analysis.groupby(segment_col, dropna=False)
        .agg(
            Customers=(customer_id, "nunique"),
            Revenue=("Total_Revenue", "sum"),
            Average_Spend=("Total_Revenue", "mean")
        )
        .reset_index()
    )