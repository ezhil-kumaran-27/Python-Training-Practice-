learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

#Linear Search - Find learner ID 103
search_id = 103
found = False

for learner in learners:
    if learner["id"] == search_id:
        print("Learner Found:", learner)
        found = True
        break
if not found:
    print("Learner Not Found")

#Sort learners by score in descending order
sorted_learners = sorted(
    learners,
    key=lambda x: x["score"],
    reverse=True
)
print("\nSorted Learners:")
for learner in sorted_learners:
    print(learner)
# Find duplicate scores using a set
scores = [learner["score"] for learner in learners]
seen = set()
duplicates = set()
for score in scores:
    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)
print("\nDuplicate Scores:", duplicates)
#Calculate average assessment score
average = sum(scores) / len(scores)

print("\nAverage Assessment Score:", average)
