import os

def part_one():
    lines: list[str] = []
    with open("input.txt", "r") as fp:
        lines: list[str] = fp.readlines()

    numbers: dict[int, int] = {}
    for number in lines:
        n: int = int(number)
        if n not in numbers:
            numbers[n] = 0

        numbers[n] += 1

    numbers = sorted(numbers.items(), key=lambda x: x[1], reverse=True)

    return numbers[0][0] * numbers[1][0] * numbers[2][0]

def part_two():
    with open("input.txt", "r") as fp:
        lines: list[str] = fp.readlines()

    numbers: dict[int, int] = {}
    for number in lines:
        n: int = int(number)
        if n not in numbers:
            numbers[n] = 0

        numbers[n] += 1

    numbers = sorted(numbers.items(), key=lambda x: x[1], reverse=False)

    return numbers[0][0] * numbers[1][0] * numbers[2][0]

if __name__ == "__main__":
    print(part_one())
    print(part_two())