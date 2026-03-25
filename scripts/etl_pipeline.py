import pandas as pd

# Load data
df = pd.read_csv("data/sales_data.csv")

print("Original Data:")
print(df.head())

# Check missing values
print("\nMissing values:")
print(df.isnull().sum())

# Check duplicate rows
print("\nDuplicate rows:", df.duplicated().sum())

# Convert order_date to datetime
df["order_date"] = pd.to_datetime(df["order_date"])

# Create revenue column
df["revenue"] = df["quantity"] * df["price"]

print("\nTransformed Data:")
print(df.head())

print("\nData info after transformation:")
df.info()

# Save cleaned data
df.to_csv("output/cleaned_sales_data.csv", index=False)

print("\nCleaned file saved successfully in output folder.")