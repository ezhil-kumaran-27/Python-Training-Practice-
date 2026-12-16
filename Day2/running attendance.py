def running_attendance(attendance):

    total = 0
    result = []

    for num in attendance:

        total += num
        result.append(total)

    return result


daily_attendance = [20, 18, 22, 19, 21]

print(running_attendance(daily_attendance))
