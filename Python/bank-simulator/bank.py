
def deposit(balance, amount):
    if amount <= 0:
        print("Enter a positive amount")
        return balance
    return balance + amount

def withdraw(balance, amount):
    if amount <= 0 or amount > balance:
        print("Invalid withdrawal")
        return balance
    return balance - amount

balance = 0
while True:
    choice = input("1 Deposit  2 Withdraw  3 Balance  4 Exit: ")
    if choice == "1":
        balance = deposit(balance, float(input("Amount: ")))
    elif choice == "2":
        balance = withdraw(balance, float(input("Amount: ")))
    elif choice == "3":
        print("Balance:", balance)
    elif choice == "4":
        break
    else:
        print("Choose 1 to 4")
