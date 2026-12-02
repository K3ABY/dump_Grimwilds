-- Decompiled with Potassium's decompiler.

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Vengeful Pack",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    Pending = true,
    Unique = true,
    Difficulty = 3,
    FlagDelay = 2,
    ForceWhenReady = "Ambush",
    Description = "The howling hasn\'t stopped since you took that pelt. Now it\'s all around you.",
    NightDescription = "Howling on every side.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "PupSlain" },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A grey-muzzled wolf, bigger than any you\'ve seen, stands in the road and sniffs the air. Its lip curls at the pelt on your pack.",
        Scene = {
            Set = "VengefulPack"
        },
        Options = { {
                Text = "Fight",
                Target = "Alpha",
                Beat = "Circle",
                Dialogue = "It isn\'t alone. They come out of the trees all at once, silent now. There\'s no talking your way out of this one.",
                Options = { {
                        Text = "Fight",
                        Target = "Alpha",
                        Outcome = "Fight"
                    } }
            } }
    },
    Outcomes = {
        Fight = {
            Items = { {
                    Item = "Hide",
                    Quantity = 2
                }, {
                    Item = "Fang",
                    Quantity = 2
                } }
        }
    },
    EnemyData = {
        Fight = {
            Wolf = {
                Priority = 4,
                LevelAddition = 1
            }
        },
        Enemies = {
            Wolf = {
                Priority = 4,
                LevelAddition = 1
            }
        }
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "They come out of the trees all at once, silent now. The biggest one, grey-muzzled and scarred, sniffs the air and bares its teeth at the pelt on your pack.",
            Options = { {
                    Text = "Fight",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "There\'s no talking your way out of this one.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Fight"
                        } }
                } }
        }
    },

    Effect = function() -- Line: 63, Name: Effect
    end
}, script.Name);