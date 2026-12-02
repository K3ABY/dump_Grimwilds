-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RedCairnAmphitheatre",
    MapType = "Gather",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Cairn",
    ForceOnly = true,
    Unique = true,
    Summons = "RedSummons",
    SummonsGrant = false,
    MinDread = 15,
    MinCamps = 2,
    Difficulty = 5,
    MapName = "The Red Cairn",
    GameInEncounter = false,
    UnlockWhy = "Beat Hrolf at the Red Cairn",
    UnlockImage = "rbxassetid://94162210705073",
    Description = "An old stone ring swallowed by the Grimwood. Greatswords stand point-down in the sand, and on the top tier a big man waits on a cairn under a red pelt for a Warrior worth the wait.",
    NightDescription = "Braziers burn along the broken tiers. On the cairn above the ring, the man under the bear skull is already on his feet.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Gather = {
        Kind = "RedCairn",
        Module = "RedCairn",
        Ambush = "RedCairnBrawl",
        Gate = "RedCairnArena",
        ChainHeal = 0.1,
        Active = {
            Blade = { 2, 3 },
            Shield = { 1, 2 },
            Banner = { 1, 2 }
        },
        Arenas = {
            Ambush = "Pit",
            Gate = "Pit"
        },
        Chains = {
            Ambush = {},
            Gate = { "RedCairnHrolf" }
        },
        ChainNeeds = {
            Gate = "RedCairnArena"
        }
    }
};