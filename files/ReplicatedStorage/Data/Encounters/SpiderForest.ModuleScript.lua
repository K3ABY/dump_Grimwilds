-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "SpiderForest",
    MapType = "Combat",
    MapName = "The Hatchery",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Unique = true,
    Description = "The webs lead to a clutch of egg sacs, and the spiders guarding them. As long as the adults live, the sacs keep hatching.",
    NightDescription = "The trees are wrapped in white, and something inside is moving.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    SceneProps = { {
            Prop = "Egg Sacs",
            Position = Vector3.new(-33, 0, 22),
            Yaw = 200,
            Scale = 1.8
        } },
    EnemyData = {
        Enemies = {
            Spider = {
                Priority = 4,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};