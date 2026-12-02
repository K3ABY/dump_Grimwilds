-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Toll Bridge",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    MinProgress = 2,
    MaxProgress = 10,
    Weight = 9,
    Enabled = false,
    Unique = true,
    Description = "Bandits have strung a chain across the old bridge. Crossing costs coin, or blood.",
    NightDescription = "Torchlight on a bridge. Voices laughing.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A rusted chain hangs across the bridge. Behind it, a bandit taps a notched blade against his palm. \"Thirty a head. Bridge upkeep.\" His friends laugh.",
        Options = { {
                Text = "Pay the toll",
                SceneImage = "rbxassetid://79907816071954",
                Dialogue = "The coins disappear into a sack. The chain drops, and the bandits wave you across with exaggerated bows.",
                Options = { {
                        Text = "Cross",
                        Outcome = "Pay"
                    } }
            }, {
                Text = "Intimidate them",
                Rolls = { {
                        Weight = 45,
                        Dialogue = "You don\'t say anything. You don\'t have to. The bandits exchange a look, drop the chain, and suddenly remember urgent business elsewhere, leaving their toll box behind.",
                        Options = { {
                                Text = "Help yourself",
                                Outcome = "Cowed"
                            } }
                    }, {
                        Weight = 55,
                        Dialogue = "The leader grins. \"Brave. Stupid, but brave.\" More of them step out from under the bridge.",
                        Options = { {
                                Text = "Fight",
                                Outcome = "Brawl"
                            } }
                    } }
            }, {
                Text = "Attack",
                SceneImage = "rbxassetid://79907816071954",
                Dialogue = "You go for the chain-holder first. The rest scramble for their weapons.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Fight"
                    } }
            } }
    },
    Outcomes = {
        Pay = {
            NoCombat = true,
            GoldCost = 30
        },
        Cowed = {
            NoCombat = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 35, 55 }
                } }
        },
        Brawl = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                }, {
                    Item = "Scrap",
                    Quantity = { 1, 2 }
                } }
        },
        Fight = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                }, {
                    Item = "Scrap",
                    Quantity = { 1, 2 }
                } }
        }
    },
    EnemyData = {
        Brawl = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 1
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 1
            }
        },
        Fight = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        },
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 88, Name: Effect
    end
};