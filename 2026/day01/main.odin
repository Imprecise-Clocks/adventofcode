package day01

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

main::proc() {
	fmt.println("The solution to part one:", part_one())
	fmt.println("The solution to part two:", part_two())
}

Item::struct {
	key: int,
	value: int
}



part_one::proc() -> int {
    data, err := os.read_entire_file_from_path(name="input.txt", allocator=context.allocator)
    if err != nil {
        return -1
    }
    defer delete(data)

    numbers := make([dynamic]int)
    defer delete(numbers)

    content := string(data)
    for line in strings.split_lines_iterator(&content) {
        value, valid := strconv.parse_int(strings.trim_space(line))

        if valid {
            append(&numbers, value)
        }
    }

	unique_numbers := make(map[int]int)
	defer delete(unique_numbers)
	for n in numbers {
		if n not_in unique_numbers {
			unique_numbers[n] = 0
		}
		unique_numbers[n] += 1
	}
	
	items := make([dynamic]Item, 0, len(unique_numbers))
	defer delete(items)
	for key, value in unique_numbers {
		append(&items, Item{key, value})
	}
	slice.sort_by(items[:], proc(a, b: Item) -> bool {
		return a.value > b.value
	})

	result := 1
	for i in 0..<3 {
		result *= items[i].key
	}
	return result
}

part_two::proc() -> int {
    data, err := os.read_entire_file_from_path(name="input.txt", allocator=context.allocator)
    if err != nil {
        return -1
    }
    defer delete(data)

    numbers := make([dynamic]int)
    defer delete(numbers)

    content := string(data)
    for line in strings.split_lines_iterator(&content) {
        value, valid := strconv.parse_int(strings.trim_space(line))

        if valid {
            append(&numbers, value)
        }
    }

	unique_numbers := make(map[int]int)
	defer delete(unique_numbers)
	for n in numbers {
		if n not_in unique_numbers {
			unique_numbers[n] = 0
		}
		unique_numbers[n] += 1
	}
	
	items := make([dynamic]Item, 0, len(unique_numbers))
	defer delete(items)
	for key, value in unique_numbers {
		append(&items, Item{key, value})
	}
	slice.sort_by(items[:], proc(a, b: Item) -> bool {
		return a.value < b.value
	})

	result := 1
	for i in 0..<3 {
		result *= items[i].key
	}
	return result}
