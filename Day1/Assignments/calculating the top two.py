
def find_top_two(learners):
    first = None
    second = None
    for learner in learners:
        if first is None or learner["score"] > first["score"]:
            second = first
            first = learner

        elif second is None or learner["score"] > second["score"]:
            second = learner
    result = []
    if first is not None:
        result.append(first)
    if second is not None:
        result.append(second)
    return result
learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 88}
]
result = find_top_two(learners)
print("Top Two Learners:")
for learner in result:
    print(learner)
print("\nEmpty List:")
print(find_top_two([]))
print("\nOne Learner:")
print(find_top_two([
    {"id": 101, "name": "Amit", "score": 75}
]))
print("\nEqual Scores:")
print(find_top_two([
    {"id": 101, "name": "Amit", "score": 90},
    {"id": 102, "name": "Neha", "score": 90},
    {"id": 103, "name": "Raj", "score": 80}
]))
