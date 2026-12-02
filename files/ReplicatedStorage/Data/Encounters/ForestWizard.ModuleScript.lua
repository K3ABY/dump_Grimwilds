-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "ForestWizard",
    MapType = "Combat",
    MapName = "The Green Ritual",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    MinEnemies = 3,
    Description = "The forest wizard is halfway through a ritual, and his goblin acolytes are guarding him. Break his focus before he finishes.",
    NightDescription = "A green light flickers between the trunks, brighter every minute.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Wizard" },
        Escorts = { "Snatch Gob", "Snatch Gob" },
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 3,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};