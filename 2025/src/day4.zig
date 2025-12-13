const std = @import("std");

pub fn part1(text: []const u8) !u64 {
    const lineEnd = std.mem.indexOfScalar(u8, text, '\n') orelse return error.NoLines;
    const lineLength: i32 = @intCast(lineEnd + 1);

    var count: u64 = 0;
    for (text, 0..) |c, i| {
        if (c != '@') continue;
        const pos: i32 = @intCast(i);

        const surround = [_]i32{
            (pos - lineLength) - 1, (pos - lineLength),     pos - lineLength + 1,
            pos - 1,                pos + 1,                (pos + lineLength) - 1,
            (pos + lineLength),     (pos + lineLength) + 1,
        };

        var surroundCount: u64 = 0;
        for (surround) |j| {
            if (j < 0 or j >= text.len) {
                continue;
            }

            const idx: usize = @intCast(j);
            if (text[idx] == '\n') {
                continue;
            }

            if (text[idx] == '@') {
                surroundCount += 1;
            }
        }

        if (surroundCount < 4) {
            count += 1;
        }
    }

    return count;
}

pub fn part2(alloc: std.mem.Allocator, input: []const u8) !u64 {
    var text: []u8 = try alloc.dupe(u8, input);
    defer alloc.free(text);

    const lineEnd = std.mem.indexOfScalar(u8, text, '\n') orelse return error.NoLines;
    const lineLength: i32 = @intCast(lineEnd + 1);

    var count: u64 = 0;
    var lastCount: u64 = 1;
    while (lastCount != count) {
        lastCount = count;

        for (text, 0..) |c, i| {
            if (c != '@') continue;
            const pos: i32 = @intCast(i);

            const surround = [_]i32{
                (pos - lineLength) - 1, (pos - lineLength),     pos - lineLength + 1,
                pos - 1,                pos + 1,                (pos + lineLength) - 1,
                (pos + lineLength),     (pos + lineLength) + 1,
            };

            var surroundCount: u64 = 0;
            for (surround) |j| {
                if (j < 0 or j >= text.len) {
                    continue;
                }

                const idx: usize = @intCast(j);
                if (text[idx] == '\n') {
                    continue;
                }

                if (text[idx] == '@') {
                    surroundCount += 1;
                }
            }

            if (surroundCount < 4) {
                count += 1;
                text[i] = 'x';
            }
        }
    }

    return count;
}

test "day 4 part 1" {
    try std.testing.expectError(error.NoLines, part1(""));

    try std.testing.expectEqual(13, part1(
        \\..@@.@@@@.
        \\@@@.@.@.@@
        \\@@@@@.@.@@
        \\@.@@@@..@.
        \\@@.@@@@.@@
        \\.@@@@@@@.@
        \\.@.@.@.@@@
        \\@.@@@.@@@@
        \\.@@@@@@@@.
        \\@.@.@@@.@.
    ));
}

test "day 4 part 2" {
    try std.testing.expectError(error.NoLines, part2(std.testing.allocator, ""));

    try std.testing.expectEqual(43, part2(std.testing.allocator,
        \\..@@.@@@@.
        \\@@@.@.@.@@
        \\@@@@@.@.@@
        \\@.@@@@..@.
        \\@@.@@@@.@@
        \\.@@@@@@@.@
        \\.@.@.@.@@@
        \\@.@@@.@@@@
        \\.@@@@@@@@.
        \\@.@.@@@.@.
    ));
}
