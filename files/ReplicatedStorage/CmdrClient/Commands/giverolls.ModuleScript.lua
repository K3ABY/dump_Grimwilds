-- Decompiled with Potassium's decompiler.

return {
    Name = "giverolls",
    Description = "Gives players race rerolls, e.g. giverolls me 5. A negative amount takes rolls away.",
    Group = "Admin",
    Aliases = { "rerolls", "addrolls" },
    Args = { {
            Type = "players",
            Name = "targets",
            Description = "The players to give rolls to"
        }, {
            Type = "integer",
            Name = "amount",
            Description = "How many rolls to give",
            Optional = true,
            Default = 1
        } }
};