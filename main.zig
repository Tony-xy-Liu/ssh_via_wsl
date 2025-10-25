const std = @import("std");

const static_args = [_][]const u8{ "C:\\Windows\\System32\\wsl.exe", "ssh" };

pub fn addStatcArgs(dynamic_args: []const []const u8, allocator: std.mem.Allocator) ![][]const u8 {
    const final_args = try allocator.alloc([]const u8, static_args.len + dynamic_args.len - 1);

    @memcpy(final_args[0..static_args.len], &static_args);
    @memcpy(final_args[static_args.len..], dynamic_args[1..]);

    return final_args;
}

test "test adding arguments" {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = std.testing.allocator;

    const initial_args: []const []const u8 = &([_][]const u8{ "ssh.exe", "-V" });
    const final_args = try addStatcArgs(initial_args, allocator);
    const expected_args = [_][]const u8{ "C:\\Windows\\System32\\wsl.exe", "ssh", "-V" };

    std.debug.assert(expected_args.len == final_args.len);

    for (expected_args, 0..) |expected, i| {
        std.debug.assert(std.mem.eql(u8, expected, final_args[i]));
    }
}

// fn formatTimestamp(allocator: std.mem.Allocator) ![]const u8 {
//     const timestamp = std.time.timestamp();

//     // Convert to epoch seconds
//     const epoch_seconds = std.time.epoch.EpochSeconds{
//         .secs = @as(u64, @intCast(std.math.max(timestamp, 0))),
//     };

//     // Format using strftime-like formatting
//     var buffer: [128]u8 = undefined;
//     const len = try epoch_seconds.formatStrftime(
//         &buffer,
//         "%Y-%m-%d %H:%M:%S", // Format string
//     );

//     return try allocator.dupe(u8, buffer[0..len]);
// }

// fn appendArgsToFile(args: []const []const u8, allocator: std.mem.Allocator) !void {
//     const file = try std.fs.cwd().createFile("C:\\Users\\Tony\\.ssh\\ssh_via_wsl_history.log", .{
//         .truncate = false, // Don't truncate existing file
//         .exclusive = false, // Don't allow multiple opens
//     });
//     defer file.close();

//     // Seek to end of file for appending
//     try file.seekFromEnd(0);

//     // Write current timestamp
//     const timestamp = std.time.timestamp();
//     const datetime = try std.fmt.allocPrint(allocator, "[{d}] ", .{timestamp});
//     defer allocator.free(datetime);
//     try file.writeAll(datetime);

//     // Write all arguments separated by spaces
//     for (args, 0..) |arg, i| {
//         if (i != 0) try file.writeAll(" ");
//         try file.writeAll(arg);
//     }

//     // Add newline
//     try file.writeAll("\n");
// }

pub fn main() !void {
    // Initialize an allocator
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    // Prepare all the arguments
    const final_args = try addStatcArgs(try std.process.argsAlloc(allocator), allocator);

    // // Log
    // try appendArgsToFile(final_args, allocator);

    // Run the subprocess
    var child = std.process.Child.init(final_args, allocator);
    _ = try child.spawnAndWait();
}
