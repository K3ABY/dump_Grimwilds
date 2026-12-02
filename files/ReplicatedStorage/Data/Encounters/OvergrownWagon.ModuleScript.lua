-- Decompiled with Potassium's decompiler.

local v1 = {
    Knurling = {
        Priority = 3,
        LevelAddition = 0
    }
};

local function fight(p2) -- Line: 7
    return {
        {
            Text = "Fight",
            Target = "Bramble",
            Beat = "Wake",
            Outcome = p2
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Overgrown Wagon",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 10,
    Weight = 8,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "A merchant wagon lies on its side, swallowed by ivy and thick grey webbing. The crates look intact.",
    NightDescription = "Something large and pale in the undergrowth.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A wagon on its side, swallowed by bramble. The crates under it are still nailed shut.",
        Scene = {
            Set = "OvergrownWagon"
        },
        Options = { {
                Text = "Pry open the crates",
                Target = "Crate",
                Beat = "Pry",
                Dialogue = "The first nail squeals out. Every vine on the wagon tightens at once.",
                Options = { {
                        Text = "Fight",
                        Target = "Bramble",
                        Beat = "Wake",
                        Outcome = "Pry"
                    } }
            }, {
                Text = "Cut down the webbing",
                Target = "Webbing",
                Beat = "Cut",
                Dialogue = "The silk comes down in good thick sheets. Then the bramble under it moves.",
                Options = { {
                        Text = "Fight",
                        Target = "Bramble",
                        Beat = "Wake",
                        Outcome = "Cut"
                    } }
            } }
    },
    Outcomes = {
        Pry = {
            Items = { {
                    Item = "Iron",
                    Quantity = { 1, 2 }
                } }
        },
        Cut = {
            Items = { {
                    Item = "Cloth",
                    Quantity = { 2, 3 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Wagon Bramble" },
        Pry = v1,
        Cut = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The wagon has been here for seasons. Webbing hangs between the wheels in heavy sheets, and the crates beneath are still nailed shut.",
            Options = { {
                    Text = "Pry open the crates",
                    Rolls = { {
                            Weight = 60,
                            Dialogue = "Iron tools, wrapped against the damp. Rusted on the outside, good metal underneath.",
                            Options = { {
                                    Text = "Take them",
                                    Outcome = "Salvage"
                                } }
                        }, {
                            Weight = 40,
                            Dialogue = "The first crate splits open and the webbing above you starts to shake. Legs. Lots of legs.",
                            Options = { {
                                    Text = "Fight",
                                    Outcome = "Nest"
                                } }
                        } }
                }, {
                    Text = "Cut down the webbing",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "You burn and cut the webs away carefully. The silk is thick enough to be worth keeping.",
                    Options = { {
                            Text = "Bundle it up",
                            Outcome = "Silk"
                        } }
                } }
        },
        Outcomes = {
            Salvage = {
                NoCombat = true,
                Items = { {
                        Item = "Iron",
                        Quantity = { 2, 3 }
                    }, {
                        Item = "Scrap",
                        Quantity = { 1, 3 }
                    } }
            },
            Nest = {
                Items = { {
                        Item = "Iron",
                        Quantity = { 2, 4 }
                    }, {
                        Item = "Poison Sac",
                        Quantity = 1
                    } }
            },
            Silk = {
                NoCombat = true,
                Items = { {
                        Item = "Cloth",
                        Quantity = { 2, 3 }
                    } },
                WeightBonus = {
                    MotherSpiderNest = 10
                }
            }
        },
        EnemyData = {
            Nest = {
                Spider = {
                    Priority = 4,
                    LevelAddition = 0
                }
            },
            Enemies = {
                Spider = {
                    Priority = 4,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 129, Name: Effect
    end
}, script.Name);