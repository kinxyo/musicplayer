```zig
const std = @import("std");
const ma = @cImport(@cInclude("miniaudio.h"));

pub fn main() !void {
    var engine: ma.ma_engine = undefined;

    // Initialize
    const result = ma.ma_engine_init(null, &engine);
    if (result != ma.MA_SUCCESS) {
        std.debug.print("Failed to initialize audio engine\n", .{});
        return error.AudioInitFailed;
    }
    defer ma.ma_engine_uninit(&engine);

    // Play sound
    const res = ma.ma_engine_play_sound(&engine, "/home/kinxyo/Music/Monster[Skillet].mp3", null);
    std.debug.print("\nres: {}\n", .{res});

    // Wait for it to finish (or just sleep)
    std.debug.print("Playing audio...\n", .{});
    std.Thread.sleep(5 * std.time.ns_per_s); // 5 seconds
}
```
