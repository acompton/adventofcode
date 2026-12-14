package advent2026

import "core:strings"
import "core:testing"


distance :: proc(input: string) -> int {
	seq := "roygbv"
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

day2_part1 := distance

day2_part2 :: proc(input: string) -> int {
	route := strings.clone(input)
	defer delete(route)

	search_order := "rvbgyo"
	search_cur := 0

	route_bytes := transmute([]u8)route
	route_idx := 0
	search_idx := 1

	outer: for route_idx < len(route_bytes) - 1 && search_cur < len(search_order) {
		cur := route_bytes[route_idx]
		target := search_order[search_cur]

		// case 1: invalid char -> skip it
		if strings.index_byte(search_order, cur) == -1 {
			route_idx += 1
			continue
		}

		// case 2: current char is the char we are searching for -> keep and continue
		if cur == target {
			route_idx += 1
			continue
		}

		// case 3: current char is not the char we are looking for -> search forward until we find one and swap it
		// search_idx is the lowest index that we can possibly find an instance of the search character
		if route_idx >= search_idx {
			// we can land in here if the continue statements above advance route_idx past search_idx
			search_idx = route_idx + 1
		}

		for ; search_idx < len(route_bytes); search_idx += 1 {
			// if we found an instance of the search target, swap it
			if route_bytes[search_idx] == target {
				route_bytes[search_idx] = cur
				route_bytes[route_idx] = target
				route_idx += 1

				continue outer
			}
		}

		// case 4: we searched forward and found nothing to swap. advance the search target and retry this item
		search_cur += 1
		search_idx = route_idx + 1
	}

	res := string(route_bytes)

	return distance(res)
}

@(test)
day2_part1_test :: proc(t: ^testing.T) {
	testing.expect_value(t, day2_part1("obbvb"), 16)
	testing.expect_value(t, day2_part1("roygbv"), 11)
	testing.expect_value(t, day2_part1("vbgyor"), 30)
	testing.expect_value(t, day2_part1("vvvvvv"), 35)
}

@(test)
day2_part2_test :: proc(t: ^testing.T) {
	testing.expect_value(t, day2_part2("rybryb"), 32)
	testing.expect_value(t, day2_part2("groovyyoyo"), 55)
	testing.expect_value(t, day2_part2("roygbvroygbvroygbv"), 103)
}
