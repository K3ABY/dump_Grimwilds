-- Decompiled with Potassium's decompiler.

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Bounty Hunters",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    Pending = true,
    Unique = true,
    Difficulty = 3,
    FlagDelay = 2,
    ForceWhenReady = "Ambush",
    Description = "Riders on the road behind you, closing fast. The peddler you robbed has put a price on your heads.",
    NightDescription = "Hoofbeats in the dark, coming this way.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "RobbedPeddler" },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Three hunters block the road, blades already out. The leader holds up a crumpled notice with your faces sketched on it. \"The old man paid in advance. Nothing personal.\"",
        Scene = {
            Set = "BountyHunters"
        },
        Options = { {
                Text = "Fight",
                Target = "Leader",
                Beat = "Notice",
                Dialogue = "Nothing personal, then.",
                Options = { {
                        Text = "Draw steel",
                        Target = "Leader",
                        Outcome = "Fight"
                    } }
            } }
    },
    Outcomes = {
        Fight = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 60, 90 }
                }, {
                    Item = "Iron",
                    Quantity = { 1, 2 }
                } }
        }
    },
    EnemyData = {
        Fight = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 1
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 1
            }
        },
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 1
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 1
            }
        }
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "Three riders block the road, crossbows already loaded. The leader holds up a crumpled notice with your faces sketched on it. \"The old man paid in advance. Nothing personal.\"",
            Options = { {
                    Text = "Fight",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "Nothing personal, then.",
                    Options = { {
                            Text = "Draw steel",
                            Outcome = "Fight"
                        } }
                } }
        }
    },

    Effect = function() -- Line: 65, Name: Effect
    end
}, script.Name);