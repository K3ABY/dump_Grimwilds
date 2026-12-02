-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "TitheHold",
    MapType = "Gather",
    MapZone = "HollowBelow",
    Enabled = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 20,
    MinProgress = 3,
    MaxProgress = 9,
    Unique = true,
    NoRematch = true,
    MapName = "The Tithe Hold",
    GameInEncounter = false,
    Description = "A delver town on the lip of a bone quarry, taken by the Mawsworn. They keep their tithes here, and their captives, and somewhere below the chant never stops.",
    NightDescription = "In the Gloom the hold burns violet. Lanterns walk the rim, and the chant rises out of the quarry like heat.",
    Gather = {
        Kind = "TitheHold",
        Module = "TitheHold",
        NoFullAmbush = true,
        Ambush = "TitheKeeper",
        Gate = "TitheKeeper",
        Patrol = "TitheHoldPatrol",
        Active = {
            Tithe = { 5, 7 },
            Bone = { 3, 5 },
            Glint = { 4, 6 }
        },
        Arenas = {
            Ambush = "Altar",
            Gate = "Altar"
        },
        Stealth = {
            PatrolSpeed = 8,
            ChaseSpeed = 22,
            InvestigateSpeed = 13,
            Investigate = 3,
            InvestigateLimit = 18,
            Notice = 0.6,
            CatchRange = 4,
            HuntLose = 4,
            Cool = 0.5,
            CrouchSight = 0.55,
            CrouchSpeed = 8,
            Glance = 1.6,
            GlanceEvery = 3
        }
    }
};