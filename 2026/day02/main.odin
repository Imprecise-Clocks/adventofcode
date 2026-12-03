#+feature dynamic-literals
package day02

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"
import "core:unicode/utf8"

main::proc() {
	fmt.println("Solution to part one", part_one())
	fmt.println("Solution to part two", part_two())
	delete(pattern)
}

pattern := map[rune]int{
    'r' = 0,
    'o' = 1,
    'y' = 2,
    'g' = 3,
    'b' = 4,
    'v' = 5,
}

part_one::proc() -> int {
	data, error := os.read_entire_file_from_path("input.txt", context.temp_allocator)
	if error != nil {
		return -1
	}
	defer free_all(context.temp_allocator)

	instructions := string(data)
	instructions = strings.trim_space(instructions)

	previous_index := pattern['r']
	total_distance := 0
	for char in instructions {
		current_index := pattern[char]
		distance := current_index - previous_index
		if distance <= 0 {
			distance += 6
		}
		total_distance += distance
		previous_index = current_index
	}
	return total_distance
}

part_two::proc() -> int {
	data, error := os.read_entire_file_from_path("input.txt", context.temp_allocator)
	if error != nil {
		return -1
	}
	defer free_all(context.temp_allocator)

	instructions := string(data)
	instructions = strings.trim_space(instructions)
	pattern['r'] = 6
    chars := utf8.string_to_runes(instructions)
	slice.sort_by(chars, proc(a, b: rune) -> bool {
		return pattern[a] > pattern[b]
	})
	pattern['r'] = 0

	previous_index := pattern['r']
	total_distance := 0
	for char in chars {
		current_index := pattern[char]
		distance := current_index - previous_index
		if distance <= 0 {
			distance += 6
		}
		total_distance += distance
		previous_index = current_index
	}
	return total_distance
}
