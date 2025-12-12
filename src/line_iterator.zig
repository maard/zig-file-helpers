const std = @import("std");
const LineIterator = @This();

/// Returns an iterator whose .next() method can be used to read the next line of a file.
/// `init` accepts `file` and `buf`,
/// `next` returns the next line without line ending character(s), and null when reading is complete,
/// making this method ideal for use in `while` loops.
reader: std.fs.File.Reader,
buf: []u8,

pub fn init(file: std.fs.File, buf: []u8) LineIterator {
    return .{
        .reader = file.reader(buf),
        .buf = buf,
    };
}

pub fn next(self: *LineIterator) !?[]const u8 {
    const line = try self.reader.interface.takeDelimiter('\n');
    if (line == null) return null;

    return std.mem.trim(u8, line.?, "\r\n");
}
