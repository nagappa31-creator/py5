%matplotlib inline
import pandas as pd
import matplotlib.pyplot as plt

# Load CSV
df = pd.read_csv("sales_data.csv")   # Upload first if using Colab

print("First Rows:")
print(df.head())

print("\nColumns:")
print(df.columns)

# Create Total (update names if needed)
df['Total'] = df['Quantity'] * df['Price']

# Group by Product
product_sales = df.groupby('Product')['Total'].sum()

# Convert Date
df['Date'] = pd.to_datetime(df['Date'])
df['Month'] = df['Date'].dt.to_period('M')

monthly_sales = df.groupby('Month')['Total'].sum()

# Plot 1
plt.figure(figsize=(8,5))
product_sales.plot(kind='bar')
plt.title("Product-wise Total Sales")
plt.show()

# Plot 2
plt.figure(figsize=(8,5))
monthly_sales.plot(kind='line', marker='o')
plt.title("Monthly Sales Trend")
plt.show()