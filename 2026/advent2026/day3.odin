package advent2026

import "core:fmt"
import "core:log"
import "core:strings"
import "core:testing"

day3_part1 :: proc(input: string) -> int {
  lines := strings.split(input, "\n")
  defer delete(lines)

  // ignore trailing empty lines
  line_count := len(lines)
  for lines[line_count-1] == "" {
    line_count -= 1
  }

  max_sq := line_count < len(lines[0]) ? line_count : len(lines[0])

  found := 0
  for i := 1; i < max_sq; i += 1 {
    for x := 0; x < len(lines[0]) - i; x += 1 {
      for y := 0; y < line_count - i; y +=1 {
        if lines[y][x] == '#' &&
          lines[y + i][x] == '#' &&
          lines[y][x + i] == '#' &&
          lines[y + i][x + i] == '#' {
            found += 1 
        }
      }
    }
  }

	return found
}

day3_part2 :: proc(input: string) -> int {
  lines := strings.split(input, "\n")
  defer delete(lines)

  // ignore trailing empty lines
  line_count := len(lines)
  for lines[line_count-1] == "" {
    line_count -= 1
  }

  max_sq := line_count < len(lines[0]) ? line_count : len(lines[0])

  found := 0
  for size := 1; size < max_sq; size += 1 {
    for dy := 0; dy < size; dy += 1 {
      dx := size - dy

      for tl_y := dy; tl_y < line_count - dx; tl_y += 1 { 
        for tl_x := 0; tl_x < len(lines[0]) - size; tl_x += 1 {
          tr_y := tl_y - dy
          tr_x := tl_x + dx

          br_y := tr_y + dx
          br_x := tr_x + dy

          bl_y := br_y + dy
          bl_x := br_x - dx

          if lines[tl_y][tl_x] == '#' &&
            lines[tr_y][tr_x] == '#' &&
            lines[br_y][br_x] == '#' &&
            lines[bl_y][bl_x] == '#' {
              found += 1
          }
        }
      }
    }
  }

	return found
}

@(test)
day3_part1_test :: proc(t: ^testing.T) {
  testing.expect_value(t, day3_part1("""
    #...#
    .....
    .....
    .....
    #...#
    """), 1)

  testing.expect_value(t, day3_part1("""
      .#..#
      .....
      .....
      .#..#
      .....
      """), 1)

  testing.expect_value(t, day3_part1("""
      .....
      .....
      .##..
      .##..
      .....
      """), 1)

  testing.expect_value(t, day3_part1("""
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """), 1)

  testing.expect_value(t, day3_part1("""
      #..#
      .##.
      .##.
      #..#
      """), 2)

  testing.expect_value(t, day3_part1("""
      #...#
      .....
      ..#.#
      .....
      #.#.#
      """), 2)

  testing.expect_value(t, day3_part1("""
      #...#..
      .......
      ..#...#
      .......
      #...#..
      .......
      ..#...#
      """), 2)

  testing.expect_value(t, day3_part1("""
      .##..
      .##.#
      .....
      #.##.
      ..##.
      """), 2)

  testing.expect_value(t, day3_part1("""
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
      """), 5)

  testing.expect_value(t, day3_part1("""
      #####
      #####
      #####
      #####
      #####
      """), 30)
}

@(test)
day3_part2_test :: proc(t: ^testing.T) {
  testing.expect_value(t, day3_part2("""
      #...#
      .....
      .....
      .....
      #...#
      """), 1)
 testing.expect_value(t, day3_part2("""
      .#...
      ....#
      .....
      #....
      ...#.
      """), 1)

  testing.expect_value(t, day3_part2("""
      ..#..
      .....
      #...#
      .....
      ..#..
      """), 1)

  testing.expect_value(t, day3_part2("""
      ....#..
      .......
      #......
      .......
      ......#
      .......
      ..#....
      """), 1)

  testing.expect_value(t, day3_part2("""
      #..#..#
      .......
      .......
      #..#..#
      .......
      .......
      #..#..#
      """), 6)

  testing.expect_value(t, day3_part2("""
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
      """), 6)

  testing.expect_value(t, day3_part2("""
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """), 5)

  testing.expect_value(t, day3_part2("""
      #######
      #######
      #######
      #######
      #######
      #######
      #######
      """), 196)
}

