-- Decompiled with Potassium's decompiler.

return {
    AutoPath = true,
    MapIdentifier = "HedgewoodTreeFight",
    MapType = "Combat",
    MapName = "Beneath the Witch Tree",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Enabled = false,
    ForceOnly = true,
    ProgressValue = 0,
    NoTrail = true,
    TimeOverride = "Night",
    Description = "The Thralls lie still beneath the witch tree.",
    NightDescription = "The Thralls lie still beneath the witch tree.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        Dialogue = "The Thralls lie still in the mud beneath the witch tree. Past them, the barricade hangs open and a green glow spills from the burrow below, where someone is singing over a pot. Head inside after her, or head back while you still can.",
        Options = { {
                Text = "Head inside",
                Outcome = "Continue"
            }, {
                Text = "Head back",
                Outcome = "Run"
            } }
    },
    Outcomes = {
        Continue = {
            NoCombat = true
        },
        Run = {
            NoCombat = true
        }
    },
    EnemyData = {
        Enemies = {}
    },

    Effect = function() -- Line: 32, Name: Effect
    end
};