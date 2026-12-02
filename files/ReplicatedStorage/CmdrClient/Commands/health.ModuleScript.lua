-- Decompiled with Potassium's decompiler.

return {
    Name = "health",
    Description = "set a player\'s health",
    Group = "Mod",
    Args = { {
            Type = "players",
            Name = "target",
            Description = "The target you want to set the health of"
        }, {
            Type = "integer",
            Name = "Value",
            Description = "The health number you want to set the given player to"
        } }
};