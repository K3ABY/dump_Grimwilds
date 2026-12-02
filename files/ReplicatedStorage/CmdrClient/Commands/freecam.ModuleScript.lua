-- Decompiled with Potassium's decompiler.

return {
    Name = "freecam",
    Description = "Toggles a free camera. Hold right mouse to look, WASD to move, E/Space up, Q/Ctrl down, Shift for faster, scroll to change speed.",
    Group = "Admin",
    Aliases = { "fc" },
    Args = { {
            Type = "number",
            Name = "speed",
            Description = "Camera speed (default 40)",
            Optional = true
        }, {
            Type = "boolean",
            Name = "hideui",
            Description = "Hide all UI while in freecam (on by default, false keeps it)",
            Optional = true
        } }
};