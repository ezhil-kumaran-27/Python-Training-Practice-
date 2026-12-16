
learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]
#Identify duplicates using a set
seen = set()
duplicates = set()
for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)
print("Duplicate Learner IDs:", sorted(duplicates))
#Create learner dictionary
learners = {
    101: "Arun",
    102: "Bala",
    103: "Kumar",
    104: "Priya",
    105: "Divya",
    106: "Ravi"
}
print("\nLearner Records:")
print(learners)
#Search learner using ID
search_id = 103

if search_id in learners:
    print("\nLearner Found:", learners[search_id])
else:
    print("\nLearner Not Found")
#Update learner name
learners[103] = "Karthik"
print("\nAfter Updating:")
print(learners)
#Dictionary lookup vs list search
search_id = 105
#Dictionary lookup
print("\nDictionary Search:", learners.get(search_id, "Not Found"))
#List search
learner_list = [
    (101, "Arun"),
    (102, "Bala"),
    (103, "Karthik"),
    (104, "Priya"),
    (105, "Divya"),
    (106, "Ravi")
]
result = "Not Found"
for learner_id, name in learner_list:
    if learner_id == search_id:
        result = name
        break
print("List Search:", result)
