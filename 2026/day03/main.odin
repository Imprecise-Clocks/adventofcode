package day03

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"

main::proc() {
	fmt.println("Solution to part one", part_one())
	fmt.println("Solution to part two", part_two())
}

part_one::proc() -> int {
	data, error := os.read_entire_file_from_path("input.txt", context.temp_allocator)
	if error != nil {
		return -1
	}
	defer free_all(context.temp_allocator)

	input := string(data)
	grid_rows := strings.split(strings.trim_space(input), "\n", allocator=context.temp_allocator)

	grid := make([][]int, len(grid_rows))
	defer {
		for row in grid {
			delete(row)
		}
		delete(grid)
	}

	for row, y in grid_rows {
		grid[y] = make([]int, len(row))
		for tree, x in row {
			grid[y][x] = int(tree == '#')
		}
	}
	
	tree_count: int
	for row, y in grid {
		for tree, x in row {
			if ! bool(tree) {
				continue
			}
			x_index := x + 1
			y_index := y + 1
			for x_index < len(row) && y_index < len(grid) {
				tree_count += int(
					bool(grid[y][x]) && bool(grid[y_index][x_index]) && bool(grid[y][x_index]) && bool(grid[y_index][x])
				)
				x_index += 1
				y_index += 1
			}
		}
	}

	return tree_count
}

part_two::proc() -> int {
	data, error := os.read_entire_file_from_path("input.txt", context.temp_allocator)
	if error != nil {
		return -1
	}
	defer free_all(context.temp_allocator)

	instructions := string(data)
	instructions = strings.trim_space(instructions)
	return -1
}
