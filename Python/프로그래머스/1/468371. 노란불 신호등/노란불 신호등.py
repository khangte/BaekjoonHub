import math


def solution(signals):
    colors = ['G', 'Y', 'R']

    arr = []

    for signal in signals:
        row = []

        for j in range(3):
            for _ in range(signal[j]):
                row.append(colors[j])

        arr.append(row)

    # 모든 신호등의 주기
    cycle = 1

    for row in arr:
        cycle = math.lcm(cycle, len(row))

    # 처음으로 모든 신호등이 Y가 되는 시간
    for time in range(cycle):
        if all(row[time % len(row)] == 'Y' for row in arr):
            return time+1

    return -1