def sort_by_score(learners):
    result = learners.copy()
    for i in range(1, len(result)):
        current = result[i]
        j = i - 1
        while j >= 0 and result[j]["score"] < current["score"]:
            result[j + 1] = result[j]
            j -= 1

        result[j + 1] = current
    return result
# Sample Data
learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]
result = sort_by_score(learners)
print("Learners Sorted by Score:")
for learner in result:
    print(learner)
print("\nOriginal List:")
for learner in learners:
    print(learner)
