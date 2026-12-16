def calculate_attendance_percentage(attendance):
    result = []
    for learner in attendance:
        name = learner["name"]
        present = learner["present"]
        total = learner["total"]

        if total == 0:
            percentage = 0
        else:
            percentage = (present / total) * 100

        result.append({
            "name": name,
            "attendance_percentage": percentage
        })
    return result
# Sample Data
attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]
result = calculate_attendance_percentage(attendance)
print("Learner Attendance Percentage:")
for learner in result:
    print(
        learner["name"],
        ":",
        f'{learner["attendance_percentage"]:.2f}%'
    )
# Edge Case: Zero Classes
zero_attendance = [
    {"id": 105, "name": "Karan", "present": 0, "total": 0}
]
print("\nZero Attendance Records:")
print(calculate_attendance_percentage(zero_attendance))
# Edge Case: Empty List
print("\nEmpty Attendance:")
print(calculate_attendance_percentage([]))
