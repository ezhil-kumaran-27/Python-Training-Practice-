scores = [10, 20, 30, 40, 50, 60, 70]
target = 90
def two_sum(scores, target):
    left = 0
    right = len(scores) - 1
    while left < right:
        total = scores[left] + scores[right]
        if total == target:
            return left, right
        elif total < target:
            left += 1
        else:
            right -= 1
    return None
result = two_sum(scores, target)
if result:
    i, j = result
    print("Pair Found:", scores[i], scores[j])
    print("Positions (0-based):", i, j)
    print("Positions (1-based):", i + 1, j + 1)
else:
    print("No Pair Found")
