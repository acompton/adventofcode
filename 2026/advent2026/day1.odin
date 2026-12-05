package advent2026

import "core:fmt"
import "core:strconv"
import "core:strings"
import "core:testing"

// Advent of Code 2026

// Day 1
// 
// Part 1: Find the 3 most common IDs in the input list
// and return their product by multiplying them together.
//
// Part 2: Find the 3 least common IDs and return their product

Entry :: struct {
  value: int,
  count: int,
}

day1 :: proc(input: string, cmp: proc(new: int, old: int) -> bool) -> int {
	lines := strings.split(input, "\n")
	defer delete(lines)

	counts := make(map[int]int)
	defer delete(counts)

	for line in lines {
		if line == "" do continue

		key, ok := strconv.parse_int(line)
		assert(ok)

		// odin returns 0 if the key doesn't exist
		counts[key] = counts[key] + 1
	}

  entries := make([dynamic]Entry)
  defer delete(entries)

	for value, count in counts {
    append(&entries, Entry{value, count})
  }

  heap := entries[:]
  heapify(heap, cmp)

  product := 1
  for i := 0; i < 3; i += 1 {
    item := heap[0]
    heap[0] = heap[len(heap)-1]
    heapify(heap[:len(heap)-1], cmp)

    product = product * item.value
  }

	return product
}

day1_part1 :: proc(input: string) -> int {
  cmp :: proc(new: int, old: int) -> bool {
    return new > old
  }

  return day1(input, cmp)
}

day1_part2 :: proc(input: string) -> int {
  cmp :: proc(new: int, old: int) -> bool {
    return new < old
  }

  return day1(input, cmp)
}

heapify :: proc(heap: []Entry, cmp: proc(new, old: int) -> bool) {
  children :: proc(node: int) -> (left, right: int) {
    left = node * 2 + 1
    right = node * 2 + 2
    return left, right
  }

  sift :: proc(heap: []Entry, cmp: proc(new, old: int) -> bool, node: int) {
    left, right := children(node)

    if left < len(heap) && cmp(heap[left].count, heap[node].count) {
      tmp := heap[left]
      heap[left] = heap[node]
      heap[node] = tmp
      sift(heap, cmp, left)
    }

    if right < len(heap) && cmp(heap[right].count, heap[node].count) {
      tmp := heap[right]
      heap[right] = heap[node]
      heap[node] = tmp
      sift(heap, cmp, right)
    }
  }

  for root := len(heap)/2-1; root >= 0; root -= 1 {
    sift(heap, cmp, root)
  }
}

@(test)
day1_test :: proc(t: ^testing.T) {
  input := """
	57
	57
	55
	57
	76
	78
	57
	45
	43
	78
	43
	76
	43
	78
	57
	45
	57
	76
	43
	43
	76
	"""

	testing.expect_value(t, day1_part1(input), 186276)
	testing.expect_value(t, day1_part2(input), 193050)
}
