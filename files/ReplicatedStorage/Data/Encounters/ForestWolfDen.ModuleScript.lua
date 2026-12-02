-- Decompiled with Potassium's decompiler.

local v1 = {
    Wolf = {
        Priority = 4,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "The Den Mother",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    Pending = true,
    MinProgress = 3,
    Weight = 10,
    Description = "A wolf den with the pack out hunting. Only the pups are home. For now.",
    NightDescription = "Howling, close. Small whimpers, closer.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    SceneProps = { {
            Prop = "Wolf Pups",
            Position = Vector3.new(-4, 0, 31),
            Yaw = 0
        } },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The den mouth is lined with old straw and older bones. Three pups tumble over each other in the entrance. Two grown wolves pace in front of them, hackles up. The rest of the pack is out hunting, and they will not be gone long.",
        Scene = {
            Set = "ForestWolfDen"
        },
        Options = { {
                Text = "Back away",
                Target = "Away",
                Beat = "Away",
                Dialogue = "You give the den a wide berth. The two guards follow you a little way to make sure you keep going, then decide to make sure of it with their teeth.",
                Options = { {
                        Text = "Fight",
                        Target = "Guards",
                        Outcome = "Away"
                    } }
            }, {
                Text = "Raid the den",
                Target = "Den",
                Beat = "Raid",
                Dialogue = "You go for the den. The guards meet you at the mouth, and somewhere behind the trees, the hunting party starts to howl.",
                Options = { {
                        Text = "Fight",
                        Target = "Guards",
                        Outcome = "Raid"
                    } }
            } }
    },
    Outcomes = {
        Away = {},
        Raid = {
            LootTable = "DenMotherLoot",
            Waves = {
                Count = 3,
                RestHeal = 0.05,
                Extra = { 0, 1, 0 },
                Text = { "The den guards stand their ground.", "The hunting party comes back, and they are not happy.", "The Den Mother comes out of the dark." }
            },
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                } },
            Solo = {
                Waves = {
                    Count = 2,
                    RestHeal = 0.05,
                    Extra = { 0, 0 },
                    Spawn = { true, false },
                    Text = { "The den guards stand their ground.", "The Den Mother comes out of the dark." }
                }
            }
        }
    },
    EnemyData = {
        Away = v1,
        Raid = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The den mouth is lined with old straw and older bones. Three pups tumble over each other in the entrance. Two grown wolves pace in front of them, hackles up. The rest of the pack is out hunting, and they will not be gone long.",
            Options = { {
                    Text = "Back away",
                    Dialogue = "You give the den a wide berth. The two guards follow you a little way to make sure you keep going, then decide to make sure of it with their teeth.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Away"
                        } }
                }, {
                    Text = "Raid the den",
                    Dialogue = "You go for the den. The guards meet you at the mouth, and somewhere behind the trees, the hunting party starts to howl.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Raid"
                        } }
                } }
        }
    },

    Effect = function() -- Line: 98, Name: Effect
    end
}, script.Name);