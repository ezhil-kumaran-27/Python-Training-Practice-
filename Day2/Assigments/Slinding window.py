attendance = [80, 90, 70, 85, 95, 75, 100]
k = 3
def sliding_window(attendance, k):
    n = len(attendance)
    if k <= 0 or k > n:
        return None
    #Calculate first window
    window_sum = sum(attendance[:k])
    max_sum = window_sum
    averages = [window_sum / k]
    #Move the window
    for i in range(k, n):
        window_sum += attendance[i]
        window_sum -= attendance[i - k]
        max_sum = max(max_sum, window_sum)
        averages.append(window_sum / k)
    return max_sum, averages
result = sliding_window(attendance, k)
if result is None:
    print("Invalid window size")
else:
    max_sum, averages = result

    print("Maximum Attendance Total:", max_sum)

    print("\nAverage Attendance:")
    for i, avg in enumerate(averages):
        print(f"Days {i + 1}-{i + k}: {avg:.2f}%")
