-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "GoblinFortCharge",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 20,
    MinProgress = 4,
    MaxProgress = 11,
    Unique = true,
    MapName = "The Goblin Fort",
    GameInEncounter = false,
    Description = "A goblin fort at the end of a forest trail. The trail is trapped, and goblins watch it from the trees.",
    NightDescription = "Torches in the trees along a forest trail, and a goblin fort at the end of it.",
    Gather = {
        Kind = "GoblinCharge",
        Module = "GoblinCharge",
        Ambush = "GoblinChargeHorde",
        NoFullAmbush = true,
        Gate = "GoblinFortYard",
        Arenas = {
            Ambush = "Field",
            Gate = "Yard"
        },
        Resume = {
            Gate = "Sack"
        },
        Phases = {
            Sack = {
                Kind = "GoblinSack",
                Module = "GoblinSack",
                Arena = "Sack",
                NoFullAmbush = true,
                Ambush = false,
                Gate = false,
                Ring = "GoblinCaveDuel",
                RingSolo = "Price",
                RingPrice = 0.25,
                Arenas = {
                    Ring = "CaveDuel"
                },
                Return = {
                    Ring = true
                },
                ReturnArenas = {
                    Ring = "CaveReturn"
                },
                Resume = {
                    Leave = "Siege"
                },
                Card = {
                    MapName = "Loot the Fort",
                    MapType = "Gather",
                    EncounterType = "Gather",
                    CardStyle = "Boss",
                    Description = "The fort is yours. Take what you can carry before the goblins regroup.",
                    NightDescription = "The fort is yours. Take what you can carry before the goblins regroup."
                }
            },
            Siege = {
                Kind = "GoblinSiege",
                Module = "GoblinSiege",
                Arena = "Siege",
                NoFullAmbush = true,
                Ambush = false,
                Gate = false,
                Ring = false,
                Return = false,
                Resume = false,
                Breach = "GoblinFortBreach",
                Held = "GoblinFortWarboss",
                FightOn = {
                    Breach = true,
                    Held = true
                },
                Arenas = {
                    Breach = "Yard",
                    Held = "Yard"
                },
                Card = {
                    MapName = "Hold the Walls",
                    MapType = "Gather",
                    EncounterType = "Gather",
                    CardStyle = "Boss",
                    Description = "The warband is back. Man the cannons and keep them off the gate.",
                    NightDescription = "The warband is back. Man the cannons and keep them off the gate."
                }
            }
        }
    }
};