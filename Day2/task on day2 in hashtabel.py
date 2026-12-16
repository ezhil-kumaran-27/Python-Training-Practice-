# 1. Create a dictionary for learners

learners = {
    101: "Amit",
    102: "Neha",
    103: "Raj",
    104: "Priya",
    102: "Neha"
}

print("Learners:", learners)


# 2. Search by learner ID

learner_id = 103

if learner_id in learners:
    print("Learner found:", learners[learner_id])
else:
    print("Learner not found")


# 3. Update a learner's name

learner_id = 103

if learner_id in learners:
    learners[learner_id] = "Rahul"
    print("Name updated successfully")
else:
    print("Learner not found")

print("Updated learners:", learners)


# 4. Use a set to identify duplicate learner IDs

learner_ids = [101, 102, 103, 102, 104, 101, 105]

seen = set()
duplicates = set()

for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)
print("Duplicate learner IDs:", duplicates)
