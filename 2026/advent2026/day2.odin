package advent2026

import "core:fmt"
import "core:log"
import "core:strings"
import "core:testing"

seq := "roygbv"

distance :: proc(input: string) -> int {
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
	// roygbv
	search_order := "rvbgyo"
	route := strings.clone(input)
	defer delete(route)

	route_bytes := transmute([]u8)route

	search := 0
	search_start := 1

	outer: for i := 0; i < len(route_bytes) - 1; i += 1 {
		if strings.index_byte(seq, route_bytes[i]) == -1 {
			log.infof("[%d] unrecognized byte '%c', skipping", i, route_bytes[i])
			continue
		}
		if route_bytes[i] == search_order[search] {
			log.infof("[%d] search match ('%c') skipping", i, route_bytes[i])
			continue
		}

		log.infof("[%d] searching for '%c' from index %d", i, search_order[search], search_start)
		for j := search_start; j < len(route_bytes); j += 1 {
			if route_bytes[j] == search_order[search] {
				log.infof("\t[%d] found '%c' at index %d", i, search_order[search], j)
				tmp := route_bytes[i]
				route_bytes[i] = route_bytes[j]
				route_bytes[j] = tmp
				search_start = j + 1
				continue outer
			}
		}

		search += 1
		search_start = i + 1
		log.infof(
			"\t[%d] not found! resuming search from %d for '%c'",
			i,
			search_start,
			search_order[search],
		)
	}

	res := string(route_bytes)
	log.infof("result:\n\tinput: %s (%d)\n\troute: %s (%d)", input, len(input), res, len(res))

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
	//testing.expect_value(t, day2_part2("groovyyoyo"), 55)
	//testing.expect_value(t, day2_part2("roygbvroygbvroygbv"), 103)
}
