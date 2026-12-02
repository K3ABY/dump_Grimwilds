-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Snatch Gob"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Tall Gob"] = {
        Priority = 1,
        LevelAddition = 0
    },
    ["Pot Gob"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Dart Gob"] = {
        Priority = 1,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    Enabled = false,
    MapIdentifier = "KingsHall",
    MapVariant = "BreakOut",
    MapType = "Combat",
    MapName = "The King Yields",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Pending = true,
    ForceOnly = true,
    Description = "The Goblin King is on his knees in his own hoard.",
    NightDescription = "The Goblin King is on his knees in his own hoard.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The Goblin King kneels in the spilled coins, crown crooked. \"Mercy! Take it back, take double!\" The warren has gone very quiet.",
        Scene = {
            Set = "GoblinKingsVerdict"
        },
        Options = { {
                Text = "Spare him",
                Target = "Banner",
                Beat = "Spare",
                Dialogue = "He fills your packs, then shoves his war banner at you. \"Wave it and my boys fight for you. Once.\"",
                Options = { {
                        Text = "Take it",
                        Target = "Banner",
                        Outcome = "Spare"
                    } }
            }, {
                Text = "Finish him",
                Target = "King",
                Beat = "Finish",
                Dialogue = "The crown rolls away. A horn sounds above, and the hall doors slam shut. Every goblin in the warren is coming.",
                Options = { {
                        Text = "Break out",
                        Target = "Doors",
                        Beat = "Horn",
                        Outcome = "Kill"
                    } }
            } }
    },
    Outcomes = {
        Spare = {
            NoCombat = true
        },
        Kill = {
            Waves = false
        }
    },
    EnemyData = {
        Kill = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The Goblin King kneels in the spilled coins, crown crooked. \"Mercy! Take it back, take double!\" The warren has gone very quiet.",
            Options = { {
                    Text = "Spare him",
                    Dialogue = "He fills your packs, then shoves his war banner at you. \"Wave it and my boys fight for you. Once.\"",
                    Options = { {
                            Text = "Take it",
                            Outcome = "Spare"
                        } }
                }, {
                    Text = "Finish him",
                    Dialogue = "The crown rolls away. A horn sounds above, and the hall doors slam shut. Every goblin in the warren is coming.",
                    Options = { {
                            Text = "Break out",
                            Outcome = "Kill"
                        } }
                } }
        }
    },

    Effect = function() -- Line: 76, Name: Effect
    end
}, script.Name);