const std = @import("std");
const ping = @import("ping");

const audio = @cImport(@cInclude("miniaudio.h"));

// https://miniaud.io/index.html
pub fn main() !void {
    std.debug.print("Mini Audio Version: {s}\n", .{audio.ma_version_string()});
}
