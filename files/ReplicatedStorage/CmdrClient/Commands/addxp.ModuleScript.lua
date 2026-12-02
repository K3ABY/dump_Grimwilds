-- Decompiled with Potassium's decompiler.

return {
    Name = "addxp",
    Description = "Gives players XP through the real AddXP, so it levels them up, grants points and unlocks, and plays the level up screen.",
    Group = "Admin",
    Aliases = { "xp" },
    Args = { {
            Type = "players",
            Name = "targets",
            Description = "The players to give XP to"
        }, {
            Type = "positiveInteger",
            Name = "amount",
            Description = "How much XP to give"
        } }
};