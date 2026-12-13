package advent2026

import "core:fmt"
import "core:os"
import "core:strings"


main :: proc() {
	fmt.println("Advent of Code 2026")
	fmt.println("-------------------")

	run_day(1, "data/day1.txt", day1_part1, day1_part2)
	run_day(2, "data/day2.txt", day2_part1, day2_part2)
	run_day(3, "data/day3.txt", day3_part1, day3_part2)
}

run_day :: proc(
	day: int,
	fname: string,
	part1: proc(input: string) -> int,
	part2: proc(input: string) -> int,
) {
	data := read_input(fname)
	defer delete(data)
	sdata := string(data)
	fmt.printf("Day %d.1\t%d\n", day, part1(sdata))
	fmt.printf("Day %d.2\t%d\n", day, part2(sdata))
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
