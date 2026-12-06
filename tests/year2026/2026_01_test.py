from main import file_reader
from main.year2026.day_01 import solve_1, solve_2

input = file_reader.read(file_name="day01.txt", path="tests/year2026/resources")


def test_solve_1():
    assert solve_1(input) == 186276


def test_solve_2():
    assert solve_2(input) == 193050
