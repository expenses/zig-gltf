const std = @import("std");
const gltf = @import("gltf");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();

    var args = std.process.args();
    _ = args.next(); // skip exe name
    const filename = args.next() orelse return error.MissingFilename;

    const file = try std.fs.cwd().openFile(filename, .{});
    defer file.close();

    const stat = try file.stat();
    const buf: []u8 = try file.readToEndAlloc(alloc, stat.size);
    defer alloc.free(buf);

    const data = try std.json.parseFromSlice(gltf.Gltf(.{ .names = false }, gltf.DefaultAttributes), alloc, buf, .{
        .ignore_unknown_fields = true,
    });
    defer data.deinit();

    std.debug.print("gltf: {}\n", .{data.value});
}
