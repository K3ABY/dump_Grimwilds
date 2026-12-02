-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Abandoned Camp",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 0,
    MaxProgress = 8,
    Weight = 9,
    Enabled = false,
    Unique = true,
    Description = "A cold firepit and a torn tent. Whoever camped here left in a hurry, and left their pack behind.",
    NightDescription = "A dark shape of a tent between the trees.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The ashes are cold and the tent has been slashed open from the inside. A heavy pack sits by the firepit, still buckled shut.",
        Options = { {
                Text = "Search the pack",
                Rolls = { {
                        Weight = 55,
                        Dialogue = "Spare cloth, a strip of hide, and a little coin wrapped in oilskin. Someone\'s loss.",
                        Options = { {
                                Text = "Take it",
                                Outcome = "Supplies"
                            } }
                    }, {
                        Weight = 30,
                        Dialogue = "Your hand closes on something cold and coiled. The viper bites before you can pull away, then slithers off into the ash.",
                        Options = { {
                                Text = "Curse and move on",
                                Outcome = "Viper"
                            } }
                    }, {
                        Weight = 15,
                        Dialogue = "Beneath the clothes, folded carefully in waxed leather, is a crafter\'s pattern.",
                        Options = { {
                                Text = "Keep it",
                                Outcome = "Pattern"
                            } }
                    } }
            }, {
                Text = "Rest by the firepit",
                SceneImage = "rbxassetid://79907816071954",
                Dialogue = "You coax the embers back to life and rest a while. Nobody comes back for the pack.",
                Options = { {
                        Text = "Move on",
                        Outcome = "Rest"
                    } }
            } }
    },
    Outcomes = {
        Supplies = {
            NoCombat = true,
            Items = { {
                    Item = "Cloth",
                    Quantity = { 1, 2 }
                }, {
                    Item = "Hide",
                    Quantity = 1
                }, {
                    Item = "Gold",
                    Quantity = { 20, 40 }
                } }
        },
        Viper = {
            NoCombat = true,
            DamagePercent = 0.15,
            Items = { {
                    Item = "Poison Sac",
                    Quantity = 1
                } }
        },
        Pattern = {
            NoCombat = true,
            Items = { {
                    Item = "Silk Cowl Pattern",
                    Quantity = 1
                } }
        },
        Rest = {
            NoCombat = true,
            HealPercent = 0.25
        }
    },
    EnemyData = {
        Enemies = {
            Wolf = {
                Priority = 4,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 81, Name: Effect
    end
};