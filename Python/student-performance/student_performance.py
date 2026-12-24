
students = {"Asha": {"Maths": 80, "Science": 72, "English": 65},
            "Ravi": {"Maths": 30, "Science": 55, "English": 48}}
for name, marks in students.items():
    total = sum(marks.values())
    average = total / len(marks)
    passed = min(marks.values()) >= 35
    if average >= 75:
        grade = "A"
    elif average >= 60:
        grade = "B"
    elif average >= 35:
        grade = "C"
    else:
        grade = "F"
    if not passed:
        grade = "F"
    print(name, total, round(average, 2), grade, "Pass" if passed else "Fail")
