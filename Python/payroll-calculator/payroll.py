
def percent(amount, rate):
    return amount * rate / 100

name = input("Name: ")
basic = float(input("Basic salary: "))
if basic >= 50000:
    allowance, deduction = percent(basic, 30), percent(basic, 15)
else:
    allowance, deduction = percent(basic, 20), percent(basic, 10)
gross = basic + allowance
print("Employee:", name)
print("Basic:", basic)
print("Allowance:", allowance)
print("Gross:", gross)
print("Deduction:", deduction)
print("Net:", gross - deduction)
