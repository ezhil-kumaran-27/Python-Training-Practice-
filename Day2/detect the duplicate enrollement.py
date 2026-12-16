def find_duplicate_enrollments(enrollments):

    seen = set()
    duplicates = set()
    result = []

    for enrollment in enrollments:

        if enrollment in seen:

            if enrollment not in duplicates:
                result.append(enrollment)
                duplicates.add(enrollment)

        else:
            seen.add(enrollment)

    return result


enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java")
]

print(find_duplicate_enrollments(enrollments))
