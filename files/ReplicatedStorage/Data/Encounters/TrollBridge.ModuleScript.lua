-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "TrollFord",
    MapType = "Combat",
    MapName = "The Troll\'s Toll",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Event",
    CardStyle = "Boss",
    MinProgress = 4,
    Weight = 7,
    Unique = true,
    Difficulty = 4,
    Description = "A wide stone bridge over a green river. On its crown, something the size of a cart is asleep, and the toll board at its foot is scratched with tally marks.",
    NightDescription = "A bridge with no torches. On its crown, two amber eyes and the clink of coins being counted.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A wide stone bridge over a green river. Up on its crown sits a troll the size of a cart, chin on his chest, breathing slow and deep. At the foot of the bridge, by the old mill, a toll board is scratched with tally marks and a chest is heavy with other people\'s coins. His goblin tollmen walk the deck, the mill yard and the far road, and none of them looks keen.",
        Scene = {
            Set = "TrollBridge"
        },
        Options = { {
                Text = "Pay the toll",
                Target = "Purse",
                Beat = "Pay",
                Dialogue = "You toss a fat purse up onto the bridge. He catches it without opening his eyes, counts it slowly, twice, grunts, and settles back against the parapet.",
                Options = { {
                        Text = "Cross",
                        Target = "Purse",
                        Outcome = "Pay"
                    } }
            }, {
                Text = "Sneak across",
                Target = "Parapet",
                Beat = "Sneak",
                Dialogue = "He\'s dozing on the crown, and his tollmen are bored. Get the whole party past him and up the far road unseen and you\'ll be on him before he wakes. If a tollman spots you, or the snoring stops, he\'ll be on you instead.",
                Options = { {
                        Text = "Keep low",
                        Target = "Parapet",
                        Outcome = "Sneak"
                    } }
            }, {
                Text = "Refuse",
                Target = "Sign",
                Beat = "Refuse",
                Dialogue = "\"No toll,\" you say. One amber eye opens. The troll heaves himself up off the deck, dragging the old mooring post behind him.",
                Options = { {
                        Text = "Fight",
                        Target = "Troll",
                        Outcome = "Fight"
                    } }
            } }
    },
    Outcomes = {
        Pay = {
            NoCombat = true,
            GoldCost = 60
        },
        Sneak = {
            Gather = {
                Kind = "TrollCrossing",
                Module = "TrollCrossing",
                Arena = "Sneak",
                FightArena = "Fight",
                Arenas = {
                    Ambush = "Fight",
                    Gate = "Fight"
                },
                Active = {},
                Then = {
                    Unseen = "Unseen",
                    Spotted = "Caught",
                    Woke = "Caught"
                },
                Stealth = {
                    Template = "Snatch Gob",
                    GuardName = "Tollman",
                    IdleAnim = "rbxassetid://138389119153871",
                    FirstAfter = 1,
                    Creep = 0.5882352941176471,
                    Sight = 22,
                    Cone = 100,
                    Ring = 5,
                    Notice = 0.6,
                    PatrolSpeed = 7,
                    ChaseSpeed = 19,
                    HuntLose = 3,
                    Glance = 1.8,
                    GlanceEvery = 2,
                    DoorRadius = 0,
                    ChaseLimit = 999,
                    MarkColour = Color3.fromRGB(240, 190, 90),
                    ConeColour = Color3.fromRGB(255, 200, 110),
                    Release = { 0, 0 }
                }
            }
        },
        Unseen = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 25, 40 }
                } }
        },
        Caught = {},
        Fight = {}
    },
    EnemyData = {
        Boss = "Bridge Troll",
        Guaranteed = { "Bridge Troll" },
        Escorts = { "Snatch Gob" },
        Enemies = {}
    },

    Effect = function() -- Line: 98, Name: Effect
    end
};