def learners_serach(learners,l_id):
    for learner in learners:
        if learner["id"]== l_id:
            return learner
    return None
learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]
result = learners_serach(learners,104)
print("Founded the learner:",result)
