const std = @import("std");

const IdSet = struct {
    lower: u64,
    upper: u64,

    fn contains(self: IdSet, id: u64) bool {
        return self.lower <= id and id <= self.upper;
    }
};

const IdSetList = struct {
    set: ?IdSet,
    next: ?IdSetList,

    fn insert(self: IdSetList, set: IdSet) void {
        if (self.set == null) {
            self.set = set;
        } else if (self.set.upper < set.lower) {
            // fully higher
            if (self.next == null) {
                self.next = .{ .set = set, .next = null };
            } else {
                self.next.insert(set);
            }
        } else if (self.set.upper >= set.lower and self.set.lower <= set.upper) {
            // intersecting
            set.lower = @min(self.set.lower, set.lower);
            set.upper = @max(self.set.upper, set.upper);
            
            // compact the next items while they are intersecting
        } else {
            // fully lower
            self.next = .{ .set = self.set, .next = self.next };
            self.set = set;
        }
    }

    fn contains(self: IdSetList, id: u64) bool {
        return self.lower <= id and id <= self.upper;
    }
};

pub fn part1(alloc: std.mem.Allocator, text: []const u8) !u64 {
    var iter = std.mem.splitScalar(u8, text, '\n');
    var elem: ?[]const u8 = iter.first();
    var idSets: std.ArrayList(IdSet) = .{};
    defer idSets.deinit(alloc);

    while (elem) |cur| : (elem = iter.next()) {
        if (cur.len == 0) {
            break;
        }

        const splitIdx = std.mem.indexOfScalar(u8, cur, '-') orelse return error.BadRange;
        try idSets.append(alloc, .{
            .lower = try std.fmt.parseInt(u64, cur[0..splitIdx], 10),
            .upper = try std.fmt.parseInt(u64, cur[(splitIdx+1)..cur.len], 10)
        });
    }

    var count: u64 = 0;
    while (elem) |cur| : (elem = iter.next()) {
        if (cur.len == 0) continue;
        const id = try std.fmt.parseInt(u64, cur, 10);
        for (idSets.items) |idSet| {
            if (idSet.contains(id)) {
                count += 1;
                break;
            }
        }
    }

    return count;
}

pub fn part2(alloc: std.mem.Allocator, text: []const u8) !u64 {
    var iter = std.mem.splitScalar(u8, text, '\n');
    var elem: ?[]const u8 = iter.first();
    var idSets: std.ArrayList(IdSet) = .{};
    defer idSets.deinit(alloc);

    while (elem) |cur| : (elem = iter.next()) {
        if (cur.len == 0) {
            break;
        }

        const splitIdx = std.mem.indexOfScalar(u8, cur, '-') orelse return error.BadRange;
        try idSets.append(alloc, .{
            .lower = try std.fmt.parseInt(u64, cur[0..splitIdx], 10),
            .upper = try std.fmt.parseInt(u64, cur[(splitIdx+1)..cur.len], 10)
        });
    }

    return 0;
}

test "day 5 part 1" {
    try std.testing.expectEqual(3, part1(std.testing.allocator,
        \\3-5
        \\10-14
        \\16-20
        \\12-18
        \\
        \\1
        \\5
        \\8
        \\11
        \\17
        \\32
    ));
}

test "day 5 part 2" {
    try std.testing.expectEqual(14, part2(std.testing.allocator,
        \\3-5
        \\10-14
        \\16-20
        \\12-18
    ));
}
