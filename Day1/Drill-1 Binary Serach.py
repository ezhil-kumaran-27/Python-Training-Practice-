#Drill 1 problem 
def binary_search(learner_ids, target):
    left = 0
    right = len(learner_ids) - 1
    while left <= right:

        mid = (left + right) // 2

        if learner_ids[mid] == target:
            return mid

        elif learner_ids[mid] < target:
            left = mid + 1

        else:
            right = mid - 1

    return -1


learner_ids = [101, 105, 109, 112, 115, 120, 125, 130, 135, 140]

print(binary_search(learner_ids, 125))
print(binary_search(learner_ids, 115))
print(binary_search(learner_ids, 200))
