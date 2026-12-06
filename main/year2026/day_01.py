from main.file_reader import read


def solve_1(input: list) -> int:
    return calculate(input, highest=True)


def solve_2(input: list) -> int:
    return calculate(input, highest=False)


def calculate(input: list, highest: bool) -> int:
    counts = {}
    for n in input:
        counts[int(n)] = counts.get(int(n), 0) + 1

    top_vals = set(sorted(counts.values(), reverse=highest)[:3])

    total = 1
    for k, v in counts.items():
        if v in top_vals:
            total *= k
    return total


if __name__ == "__main__":
    input = read("day01-01.txt", "main/year2026/resources")
    print(solve_1(input))  # 147517440
    print(solve_2(input))  # 333520242
