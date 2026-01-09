const std = @import("std");
const ci = @cImport(@cInclude("miniaudio.h"));
const io = @import("io.zig");
const term = @import("terminal.zig");

const Audio = struct {
    engine: ci.ma_engine = undefined,

    pub fn init(self: *Audio) !void {
        const result = ci.ma_engine_init(null, &self.engine);
        if (result != ci.MA_SUCCESS) return error.AudioInitFailed;
    }

    pub fn deinit(self: *Audio) void {
        ci.ma_engine_uninit(&self.engine);
    }

    pub fn playTrack(self: *Audio, path: [:0]const u8) !void {
        const result = ci.ma_engine_play_sound(&self.engine, path, null);
        if (result != ci.MA_SUCCESS) {
            std.log.err("err: {}\n", .{result});
            return error.FailedToPlayTrack;
        }
    }
};

pub fn main() !void {
    var music: Audio = .{};
    try music.init();
    defer music.deinit();

    var args = std.process.args();
    _ = args.skip();

    const track = args.next() orelse return error.NoTrackProvided;
    try music.playTrack(track);

    std.log.info("Playing...\n", .{});

    const hn = term.enableRaw();
    defer term.disableRaw(hn);

    while (true) {
        if (try io.inputChar() == 'q') break;
    }
}
