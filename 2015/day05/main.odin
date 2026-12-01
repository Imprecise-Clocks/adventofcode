package day05

import "core:crypto/legacy/md5"
import "core:encoding/hex"
import "core:fmt"
import "core:os"

part_one :: proc() -> int {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		fmt.println("Could not open input.txt")
		return -1
	}
	defer delete(data)
	return -1
}

part_two :: proc() -> int {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		fmt.println("Could not open input.txt")
		return -1
	}
	defer delete(data)
	return -1
}

main :: proc() {
	fmt.println("Result for part one: ", part_one())
	fmt.println("Result for part two: ", part_two())
}
