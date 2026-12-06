from main.file_reader import read


def solve_1(input: list) -> int:
    return sum(calculate(barcode) for barcode in input)


def solve_2(input: list) -> int:
    return calculate("".join(input))


def calculate(barcode: str) -> int:
    for i in range(1, len(barcode) + 1):
        for si in range(i):
            if len(set(barcode[si::i]) - {"?"}) > 1:
                break
        else:
            return i


if __name__ == "__main__":
    input = read("day04-01.txt", "main/year2026/resources")
    print(solve_1(input))  # 8005
    print(solve_2(input))  # 1965
