from main.file_reader import read


def solve_1(input: list) -> int:
    return count_squares(parse(input))


def solve_2(input: list) -> int:
    return count_squares(parse(input), rotations=True)


def parse(input: list) -> set:
    return {
        (r, c) for r, line in enumerate(input) for c, ch in enumerate(line) if ch == "#"
    }


def count_squares(trees: set, rotations: bool = False) -> int:
    num_squares = 0
    for r, c in trees:
        for r2, c2 in trees:
            dr, dc = r2 - r, c2 - c
            if dc > 0 and (dr >= 0 if rotations else dr == 0):
                if (r + dc, c - dr) in trees and (r2 + dc, c2 - dr) in trees:
                    num_squares += 1
    return num_squares


if __name__ == "__main__":
    input = read("day03-01.txt", "main/year2026/resources")
    print(solve_1(input))  # 306
    print(solve_2(input))  # 1254
