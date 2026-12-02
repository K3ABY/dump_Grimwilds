-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapType = "Combat",
    MapName = "The Descent",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    CardStyle = "Descent",
    ForceOnly = true,
    NoTrail = true,
    ProgressValue = 0,
    Description = "Under the Heart of the Grimwood the great tree\'s roots plunge into the dark. Follow them down.",
    NightDescription = "Under the Heart of the Grimwood the great tree\'s roots plunge into the dark. Follow them down.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Where the Colossus tore free, the ground has split open. The great tree\'s roots plunge down through it, wet and glowing a pale teal from somewhere far below. A cold wind comes up out of the dark, smelling of water and rot.",
        Options = { {
                Text = "Climb down the roots",
                Dialogue = "Hand over hand, root by root. The glow grows around you until the forest above is a pale coin of light, and then not even that.",
                Options = { {
                        Text = "Reach the bottom",
                        Outcome = "Climb"
                    } }
            }, {
                Text = "Ride the sapfall",
                Dialogue = "A slick of glowing sap runs down the inside of the biggest root. You sit, and you let go. Delver coin glints in the sap as it carries you down.",
                Options = { {
                        Text = "Land in the dark",
                        Outcome = "Sapfall"
                    } }
            } }
    },
    Outcomes = {
        Climb = {
            NoCombat = true,
            HealPercent = 0.25
        },
        Sapfall = {
            NoCombat = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 50, 80 }
                } }
        }
    },
    EnemyData = {
        Enemies = {}
    },

    Effect = function() -- Line: 57, Name: Effect
    end
};