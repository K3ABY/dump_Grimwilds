-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "OfferingGrotto",
    MapVariant = "Offering",
    MapType = "Combat",
    MapName = "The Offering Tree",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 2,
    MaxProgress = 8,
    Weight = 8,
    Unique = true,
    MinEnemies = 2,
    Description = "Blue roots hang through the grotto roof from a tree far above. Delvers left gifts at its feet, and something small has started to grow among them.",
    NightDescription = "The blue roots glow in the dark. At their feet, a pile of old gifts, and a sapling that wasn\'t there yesterday.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Claim = 1,
        Dialogue = "Delvers have left gifts at the great tree\'s roots for years. Something has taken root among them. The first to step up gives something of their own.",
        NoGearDialogue = "Delvers have left gifts at the great tree\'s roots for years. Something has taken root among them. None of you wears anything the tree would take.",
        Scene = {
            Set = "OfferingTree"
        },
        Options = { {
                Text = "Make an offering",
                Target = "Heart",
                GearPick = {
                    Outcome = "Offer",
                    Fallback = "Gifts",
                    Dialogue = "%s steps up to the heart. Hang one piece of gear in the roots. Cut the sapling down before it takes root and the tree hands it back, grafted.",
                    Beat = "Offer",
                    Target = "Heart",
                    BeatCaption = "The heart drinks it in. The sapling wakes."
                }
            }, {
                Text = "Take the gifts",
                Target = "Gifts",
                Beat = "Gifts",
                BeatCaption = "The sapling shudders. The roots creak awake.",
                Outcome = "Gifts"
            } }
    },
    Outcomes = {
        Offer = {},
        Gifts = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 100, 150 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Mire Sapling", "Amberback Thrall" },
        Enemies = {
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 66, Name: Effect
    end
};