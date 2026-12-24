
sales = {"Asha": 120000, "Ravi": 65000, "Sana": 95000}

def level(value):
    if value >= 100000:
        return "Excellent"
    elif value >= 80000:
        return "Good"
    return "Needs improvement"

total = sum(sales.values())
print("Total:", total)
print("Average:", total / len(sales))
print("Highest:", max(sales, key=sales.get))
print("Lowest:", min(sales, key=sales.get))
for name, value in sales.items():
    print(name, value, level(value))
