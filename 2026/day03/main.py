import os
import numpy as np
from scipy.signal import convolve2d
import torch
import torch.nn.functional as F


def is_square_tree(x_start: int, y_start: int, x_index: int, y_index: int, grid: list[list[int]]) -> int:
    return grid[y_start][x_index] and grid[y_start][x_start] and grid[y_index][x_start] and grid[y_index][x_index] 

def part_one():
    grid: list[list[int]] = []
    with open("input.txt", "r") as fp:
        lines: list[str] = fp.readlines()
        grid = [[int(i) for i in list(l.strip().replace("#", "1").replace(".", "0"))] for l in lines]

    tree_cunt: int = 0
    for y, line in enumerate(grid):
        for x, tree in enumerate(line):
            if not tree:
                continue

            # diagonal approach
            x_index: int = x + 1
            y_index: int = y + 1
            while (x_index < len(line) and y_index < len(grid)):
                tree_cunt += int(is_square_tree(x, y, x_index, y_index, grid))
                x_index += 1
                y_index += 1

    return tree_cunt

def create_kernel(size: int) -> list[np.ndarray]:
    kernels = np.zeros((size - 1, size, size))
    for i, k in enumerate(kernels):
        k[0][i] = 1
        k[i][size-1] = 1
        k[size - 1][size - 1 - i] = 1
        k[size - 1 - i][0] = 1

    return kernels

def create_kernels(max_size: int) -> list[np.ndarray]:
    kernels: list[np.ndarray] = []
    for k in range(2, max_size + 1):
        kernels.extend(create_kernel(k))

    return kernels

def part_two():
    grid: list[list[int]] = []
    with open("input.txt", "r") as fp:
        lines: list[str] = fp.readlines()
        grid = [[int(i) for i in list(l.strip().replace("#", "1").replace(".", "0"))] for l in lines]

    grid = np.array(grid)
    kernels = create_kernels(len(grid))
    tree_cunt = 0

    device = torch.device("cuda") if torch.cuda.is_available() else torch.device("cpu")
    with torch.no_grad():
        grid = torch.tensor(grid, dtype=torch.float32, device=device).unsqueeze(0).unsqueeze(0)
        total = torch.tensor(0, device=device)
        for k in kernels:
            k = torch.tensor(k, dtype=torch.float32, device=device).unsqueeze(0).unsqueeze(0)
            out = F.conv2d(grid, k, padding=0)
            total += (out == 4).sum()
        tree_cunt += total.item()

    return tree_cunt

if __name__ == "__main__":
    print(part_one())
    print(part_two())