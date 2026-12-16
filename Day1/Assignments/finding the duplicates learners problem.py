
def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicates = set()

    for enrollment in enrollments:
        if enrollment in seen:
            duplicates.add(enrollment)
        else:
            seen.add(enrollment)

    return duplicates
# Sample Data
enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]
result = find_duplicate_enrollments(enrollments)

print("Duplicate Enrollments:")

for enrollment in sorted(result):
    print(enrollment)
# Additional Test Cases
print("\nNo Duplicates:")
print(find_duplicate_enrollments([
    (101, "Python"),
    (102, "Java")
]))
print("\nAll Duplicates:")
print(find_duplicate_enrollments([
    (101, "Python"),
    (101, "Python"),
    (101, "Python")
]))
