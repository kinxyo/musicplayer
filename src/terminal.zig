const std = @import("std");
const io = @import("io.zig");

pub fn enableRaw() std.posix.termios {
    const hn = io.getHandle();
    const original = std.posix.tcgetattr(hn) catch {
        // TODO: properly log error
        std.log.err("Failed to set terminal flags.", .{});
        std.process.exit(1);
    };

    var raw = original;
    raw.lflag.ECHO = false;
    raw.lflag.ICANON = false;

    std.posix.tcsetattr(hn, .FLUSH, raw) catch {
        // TODO: properly log error
        std.log.err("Failed to set terminal flags.", .{});
        std.process.exit(1);
    };
    return original;
}

/// Panics on failure
pub fn disableRaw(original: std.posix.termios) void {
    std.posix.tcsetattr(io.getHandle(), .FLUSH, original) catch {
        std.log.err("Failed to disable the raw mode.", .{});
        std.process.exit(1);
    };
}

pub fn prod() std.posix.termios {
    io.clear_screen();
    io.cursor_hide();
    io.flush();
    return enableRaw();
}

pub fn end_prod(terminal_state: std.posix.termios) void {
    disableRaw(terminal_state);
    io.cursor_hide();
    io.clear_screen();
    io.flush();
}
