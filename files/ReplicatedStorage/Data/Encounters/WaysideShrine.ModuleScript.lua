-- Decompiled with Potassium's decompiler.

local v1 = {
    Wolf = {
        Priority = 4,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Wayside Shrine",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    Weight = 9,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "A mossy roadside shrine with a flickering ward-stone, and a moss-backed wolf asleep beside it.",
    NightDescription = "A faint teal light by the roadside.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A moss-eaten shrine by the road. Its ward-stone flickers, and something sleeps beside it.",
        Scene = {
            Set = "WaysideShrine"
        },
        Options = {
            {
                Text = "Kneel and pray",
                Target = "Kneel",
                Beat = "Pray",
                Upfront = "Pray",
                Reward = "Reward: the whole party heals 20%",
                Dialogue = "Warmth runs through you, and every wound closes a little. Beside the stone, a pair of teal eyes opens.",
                Options = { {
                        Text = "Stand your ground",
                        Target = "Warden",
                        Beat = "Ambush",
                        Outcome = "Pray"
                    } }
            },
            {
                Text = "Take the offerings",
                Target = "Bowl",
                Beat = "Offerings",
                Upfront = "Offerings",
                Reward = "Reward: 60 to 90 gold each",
                Dialogue = "Cold green coins, a good fistful each. The sleeping wolf lifts its head and sniffs.",
                Options = { {
                        Text = "Fight",
                        Target = "Warden",
                        Beat = "Ambush",
                        Outcome = "Offerings"
                    } }
            },
            {
                Text = "Pry out the ward-stone",
                Target = "WardStone",
                Beat = "Pry",
                Upfront = "WardStone",
                Reward = "Reward: a Ward Stone and 20 to 30 gold each",
                Dialogue = "The stone comes free with a crack, and a few coins with it. The light dies, and the warden wakes.",
                Options = { {
                        Text = "Fight",
                        Target = "Warden",
                        Beat = "Ambush",
                        Outcome = "WardStone"
                    } }
            }
        }
    },
    Outcomes = {
        Pray = {
            HealPercent = 0.2
        },
        Offerings = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 60, 90 }
                } },
            WeightBonus = {
                HollowedGrove = 10
            }
        },
        WardStone = {
            Items = { {
                    Item = "Ward Stone",
                    Quantity = 1
                }, {
                    Item = "Gold",
                    Quantity = { 20, 30 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Moss Warden" },
        Front = "Moss Warden",
        Pray = v1,
        Offerings = v1,
        WardStone = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 84, Name: Effect
    end
}, script.Name);