-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Wounded Hunter",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 9,
    Weight = 9,
    Enabled = false,
    Unique = true,
    Description = "A hunter lies against a tree, his leg torn open. He knows something about what\'s out here.",
    NightDescription = "Someone groaning in the dark.",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A hunter slumps against an oak, his leg torn open by something huge. \"The old bear...\" he rasps. \"It\'s not right anymore. Eyes like swamp-fire. It dens by the hives.\"",
        Options = { {
                Text = "Bind his wounds",
                SceneImage = "rbxassetid://79907816071954",
                Dialogue = "You bind the wound as best you can. He presses his spare kit into your hands. \"Find the hives. End it, before it ends anyone else.\"",
                Options = { {
                        Text = "Take the kit",
                        Outcome = "Help"
                    } }
            }, {
                Text = "Search his pack",
                SceneImage = "rbxassetid://79907816071954",
                Dialogue = "You take what he can\'t carry. He watches you do it, and says nothing at all.",
                Options = { {
                        Text = "Leave him",
                        Outcome = "Rob"
                    } }
            } }
    },
    Outcomes = {
        Help = {
            NoCombat = true,
            Items = { {
                    Item = "Hide",
                    Quantity = { 1, 2 }
                }, {
                    Item = "Fang",
                    Quantity = 1
                } },
            WeightBonus = {
                OldGrizzle = 20
            }
        },
        Rob = {
            NoCombat = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                }, {
                    Item = "Hide",
                    Quantity = { 2, 3 }
                } }
        }
    },
    EnemyData = {
        Enemies = {
            Wolf = {
                Priority = 4,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 70, Name: Effect
    end
};