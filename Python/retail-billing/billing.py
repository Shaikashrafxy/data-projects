
# Example rules: 10% discount from 1000, then 5% tax
cart = [{"name": "Rice", "price": 60, "qty": 10},
        {"name": "Oil", "price": 150, "qty": 4}]
subtotal = 0
for item in cart:
    total = item["price"] * item["qty"]
    subtotal += total
    print(item["name"], item["qty"], "x", item["price"], "=", total)
discount = subtotal * 0.10 if subtotal >= 1000 else 0
tax = (subtotal - discount) * 0.05
print("Subtotal:", subtotal)
print("Discount:", discount)
print("Tax:", tax)
print("Final bill:", subtotal - discount + tax)
