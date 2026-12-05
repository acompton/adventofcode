package advent2026

import "core:fmt"
import "core:os"
import "core:strings"


main :: proc() {
	fmt.println("Advent of Code 2026")
	fmt.println("-------------------")

	{
		data := read_input("data/day1.txt")
		defer delete(data)
		sdata := string(data)
		fmt.printf("Day 1.1\t%d\n", day1_part1(sdata))
		fmt.printf("Day 1.2\t%d\n", day1_part2(sdata))
	}
}

read_input :: proc(file: string) -> []byte {
	f, err := os.open(file)
	defer os.close(f)

	if err != nil {
		sb := strings.builder_make()
		fmt.sbprintf(&sb, "Failed to open '%s': %s", file, os.error_string(err))
		panic(strings.to_string(sb))
	}

	fdata, ferror := os.read_entire_file_from_file(f, context.allocator)
	if ferror != nil {
		sb := strings.builder_make()
		fmt.sbprintf(&sb, "Error reading '%s': %s", file, os.error_string(ferror))
		panic(strings.to_string(sb))
	}

	return fdata
}
