package advent2026

import "core:fmt"
import "core:strings"
import "core:testing"

seq :: "roygbv"

day2_part1 :: proc(input: string) -> int {
	dist := 0

	pos := 0
	for i in input {
		next_pos := strings.index_rune(seq, i)
		if next_pos == -1 do continue

		move := 0
		if next_pos == pos {
			move = len(seq)
		} else if next_pos > pos {
			move = next_pos - pos
		} else {
			move = len(seq) - pos + next_pos
		}

		dist += move
		pos = next_pos
	}

	return dist
}

day2_part2 :: proc(input: string) -> int {
	return 0
}

@(test)
day2_part1_test :: proc(t: ^testing.T) {
	testing.expect_value(t, day2_part1("obbvb"), 16)
	testing.expect_value(t, day2_part1("roygbv"), 11)
	testing.expect_value(t, day2_part1("vbgyor"), 30)
	testing.expect_value(t, day2_part1("vvvvvv"), 35)
}
