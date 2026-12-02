-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Bandit Thief"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = {
    ["Bandit Thief"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Snatch Gob"] = {
        Priority = 3,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Turf War",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    Pending = true,
    MinProgress = 1,
    Weight = 10,
    Description = "Bandits and goblins are fighting over the same stretch of trail. Pick your moment, or pick a side.",
    NightDescription = "Shouting on the trail ahead. Steel, and cackling.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The trail ahead is a brawl. A bandit crew has a goblin gang backed against a fallen log, and both sides are shouting over a stolen cart. Neither has seen you yet.",
        Scene = {
            Set = "Forest3"
        },
        Options = { {
                Text = "Charge in",
                Target = "Brawl",
                Beat = "Charge",
                Dialogue = "You crash in from the side. For a heartbeat they all stare at you, then go right back to stabbing each other. And you.",
                Options = { {
                        Text = "Fight",
                        Target = "Brawl",
                        Outcome = "Charge"
                    } }
            }, {
                Text = "Wait in the brush",
                Target = "Brush",
                Beat = "Wait",
                Dialogue = "You let them bleed each other for a while. By the time you step out they are bruised and tired, and suddenly very friendly with each other.",
                Options = { {
                        Text = "Fight",
                        Target = "Brawl",
                        Outcome = "Wait"
                    } }
            }, {
                Text = "Side with the goblins",
                Target = "Leader",
                Beat = "Side",
                Dialogue = "You whistle at the goblins and point at the bandits. Their leader grins with far too many teeth. \"Shinies after,\" it says. \"Many shinies.\"",
                Options = { {
                        Text = "Fight",
                        Target = "Brawl",
                        Outcome = "Side"
                    } }
            } }
    },
    Outcomes = {
        Charge = {
            Infighting = true,
            Factions = {
                ["Bandit Thief"] = "Bandits",
                ["Bandit Duelist"] = "Bandits",
                ["Snatch Gob"] = "Goblins"
            },
            BackRow = { "Snatch Gob", "Snatch Gob" }
        },
        Wait = {
            BackRow = { "Snatch Gob" }
        },
        Side = {
            Allies = { {
                    Name = "Snatch Gob",
                    Count = 2
                } }
        }
    },
    EnemyData = {
        Charge = v1,
        Wait = v2,
        Side = v1,
        Enemies = v2
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The trail ahead is a brawl. A bandit crew has a goblin gang backed against a fallen log, and both sides are shouting over a stolen cart. Neither has seen you yet.",
            Options = { {
                    Text = "Charge in",
                    Dialogue = "You crash in from the side. For a heartbeat they all stare at you, then go right back to stabbing each other. And you.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Charge"
                        } }
                }, {
                    Text = "Wait in the brush",
                    Dialogue = "You let them bleed each other for a while. By the time you step out they are bruised and tired, and suddenly very friendly with each other.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Wait"
                        } }
                }, {
                    Text = "Side with the goblins",
                    Dialogue = "You whistle at the goblins and point at the bandits. Their leader grins with far too many teeth. \"Shinies after,\" it says. \"Many shinies.\"",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Side"
                        } }
                } }
        }
    },

    Effect = function() -- Line: 103, Name: Effect
    end
}, script.Name);