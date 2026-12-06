from collections import defaultdict

from main.file_reader import read


def solve_1(input: list) -> int:
    left = []
    right = []
    for i in input:
        left_id, right_id = i.split()
        left.append(int(left_id))
        right.append(int(right_id))

    return sum(abs(a - b) for a, b in zip(sorted(left), sorted(right)))


def solve_2(input: list) -> int:
    left = []
    right = defaultdict(int)
    for i in input:
        left_id, right_id = i.split()
        left.append(int(left_id))
        right[int(right_id)] = right[int(right_id)] + 1

    return sum(n * right[n] for n in left)


if __name__ == "__main__":
    input = read("day01-01.txt", "main/year2024/resources")
    print(solve_1(input))  # 2756096
    print(solve_2(input))  # 23117829
