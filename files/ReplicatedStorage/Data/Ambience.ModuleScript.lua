-- Decompiled with Potassium's decompiler.

return {
    Music = {
        ForestCombat = {
            Sound = {
                SoundId = "rbxassetid://139532620892393",
                Volume = 0.91
            }
        },
        ForestBoss = {
            Sound = {
                SoundId = "rbxassetid://110248090446362",
                Volume = 0.91
            }
        },
        ForestCamp = {
            Sound = {
                SoundId = "rbxassetid://104816579407436",
                Volume = 0.25
            }
        },
        SigmaPhonk = {
            Sound = {
                SoundId = "rbxassetid://8413998658",
                Volume = 0.15
            }
        },
        ForestVoteTransition = {
            Sound = {
                SoundId = "rbxassetid://78902679016903",
                Volume = 0.25
            }
        },
        HollowCombat = {
            Sound = {
                SoundId = "rbxassetid://117747648421825",
                Volume = 0.91
            }
        },
        HollowBoss = {
            Sound = {
                SoundId = "rbxassetid://80039885993153",
                Volume = 0.91,
                PlaybackRegionsEnabled = true,
                LoopRegion = NumberRange.new(28.364, 106.909)
            }
        },
        HollowCamp = {
            Sound = {
                SoundId = "rbxassetid://97729854821068",
                Volume = 0.25
            }
        },
        HexMawStandard = {
            IntroVolume = 0.83,
            Sound = {
                SoundId = "rbxassetid://111593755806709",
                Volume = 0.59,
                PlaybackRegionsEnabled = true,
                LoopRegion = NumberRange.new(14.5636, 88.4097)
            }
        },
        HexMawRunning = {
            Sound = {
                SoundId = "rbxassetid://134545743394005",
                Volume = 0.48,
                PlaybackRegionsEnabled = true,
                LoopRegion = NumberRange.new(2.0028, 33.6962)
            }
        },
        UndercoilPhase1 = {
            Sound = {
                SoundId = "rbxassetid://106055099486368",
                Volume = 0.43,
                PlaybackRegionsEnabled = true,
                LoopRegion = NumberRange.new(28.364, 72)
            }
        },
        UndercoilInside = {
            Sound = {
                SoundId = "rbxassetid://117415183424133",
                Volume = 0.36
            }
        },
        UndercoilOutside = {
            Start = 0,
            Sound = {
                SoundId = "rbxassetid://125196717535834",
                Volume = 0.3
            }
        },
        UndercoilCrown = {
            Start = 17.455,
            Sound = {
                SoundId = "rbxassetid://117415183424133",
                Volume = 0.36
            }
        },
        StormslingerStandard = {
            Sound = {
                SoundId = "rbxassetid://72405177718857",
                Volume = 0.7,
                PlaybackRegionsEnabled = true,
                LoopRegion = NumberRange.new(17.008, 88.8188)
            }
        },
        StormslingerUltimate = {
            Sync = {
                From = "StormslingerStandard",
                Bar = 1.889763779527559,
                Fade = 0.6
            },
            Sound = {
                SoundId = "rbxassetid://70795874354253",
                Volume = 0.58
            }
        },
        KnellExploration = {
            Sound = {
                SoundId = "rbxassetid://113940464787411",
                Volume = 0.47
            }
        },
        KnellDoor = {
            Once = true,
            Sound = {
                SoundId = "rbxassetid://134644884943492",
                Volume = 0.47
            }
        },
        KnellWaves = {
            Sound = {
                SoundId = "rbxassetid://114638352859508",
                Volume = 0.47
            }
        },
        KnellBoss = {
            Sound = {
                SoundId = "rbxassetid://92509560096465",
                Volume = 0.47
            }
        },
        KnellBossCracked = {
            Sync = {
                From = "KnellBoss",
                Bar = 2,
                Fade = 1,
                Now = true
            },
            Sound = {
                SoundId = "rbxassetid://76017837789340",
                Volume = 0.47
            }
        },
        Hold = {
            Silent = true
        }
    },
    Sounds = {
        AttributeChanged = {
            SoundId = "rbxassetid://136159445337249",
            Volume = 0.98
        },
        TurnCharge = {
            SoundId = "rbxassetid://136902852818481",
            Volume = 0.45
        },
        TurnTick = {
            SoundId = "rbxassetid://101789169398623",
            Volume = 0.4
        },
        TurnGuard = {
            SoundId = "rbxassetid://106441349957166",
            Volume = 0.55
        },
        YourTurn = {
            SoundId = "rbxassetid://100618525286840",
            Volume = 0.6
        },
        ToolEquip = {
            SoundId = "rbxassetid://109258610136891",
            Volume = 0.48
        },
        ToolUnequip = {
            SoundId = "rbxassetid://97103369902128",
            Volume = 1.04
        },
        ToolMove = {
            SoundId = "rbxassetid://90520566563093",
            Volume = 0.36
        },
        ToolRemove = {
            SoundId = "rbxassetid://9113242188",
            Volume = 1
        },
        ButtonPress = {
            SoundId = "rbxassetid://81829083025929",
            Volume = 0.5
        },
        EquipItem = {
            SoundId = "rbxassetid://109258610136891",
            Volume = 0.48
        },
        UnequipItem = {
            SoundId = "rbxassetid://97103369902128",
            Volume = 1.04
        },
        SkillCheckHit = {
            SoundId = "rbxassetid://108768745806114",
            Volume = 0.55
        },
        SkillCheckMissed = {
            SoundId = "rbxassetid://140910216",
            Volume = 1
        },
        CurrencyAdded = {
            SoundId = "rbxassetid://124390166306985",
            Volume = 0.41
        },
        CurrencyRemoved = {
            SoundId = "rbxassetid://88785363258158",
            Volume = 0.46
        },
        DialogueStart = {
            SoundId = "rbxassetid://8723348363",
            Volume = 1
        },
        DialogueEnd = {
            SoundId = "rbxassetid://94922572272481",
            Volume = 1
        },
        GuardCrack = {
            SoundId = "rbxassetid://108445072631202",
            Volume = 0.6
        },
        FailError = {
            SoundId = "rbxassetid://128280712331480",
            Volume = 0.57
        },
        Reward = {
            SoundId = "rbxassetid://7381721556",
            Volume = 1
        },
        BigReward = {
            SoundId = "rbxassetid://106443819645781",
            Volume = 0.56
        },
        LevelUp = {
            SoundId = "rbxassetid://123263947849954",
            Volume = 0.79
        },
        LevelUpRiser = {
            SoundId = "rbxassetid://98441377595130",
            Volume = 0.81
        },
        LevelUpGust = {
            SoundId = "rbxassetid://120290534575066",
            Volume = 0.7,
            PlaybackSpeed = 0.85
        },
        LevelUpSparkle = {
            SoundId = "rbxassetid://126577633286905",
            Volume = 0.29
        },
        LevelUpBoom = {
            SoundId = "rbxassetid://104640925284080",
            Volume = 1.53
        },
        LevelUpChime = {
            SoundId = "rbxassetid://96585800872025",
            Volume = 0.5
        },
        LevelUpShine = {
            SoundId = "rbxassetid://74676764530077",
            Volume = 0.85
        },
        LevelUpTail = {
            SoundId = "rbxassetid://105271101350340",
            Volume = 0.3
        },
        LevelUpPoint = {
            SoundId = "rbxassetid://75914430104986",
            Volume = 0.6
        },
        LevelUpUnlock = {
            SoundId = "rbxassetid://120076766654695",
            Volume = 0.64
        },
        XPTick = {
            SoundId = "rbxassetid://90994078771420",
            Volume = 0.48
        },
        Notification = {
            SoundId = "rbxassetid://97881181065416",
            Volume = 1
        },
        LightningStrike = {
            SoundId = "rbxassetid://123469822942802",
            Volume = 1
        },
        Rain = {
            SoundId = "rbxassetid://6444058245",
            Volume = 1
        },
        CloseNotification = {
            SoundId = "rbxassetid://124018322190013",
            Volume = 0.5,
            PlaybackSpeed = 0.5
        },
        PreviewItem = {
            SoundId = "rbxassetid://79312941627824",
            Volume = 0.2,
            PlaybackSpeed = 0.8
        },
        QuestAdded = {
            SoundId = "rbxassetid://140419294351439",
            Volume = 1
        },
        Typing = {
            SoundId = "rbxassetid://71505289351404",
            Volume = 0.3
        },
        UIOpen = {
            SoundId = "rbxassetid://123232444091030",
            Volume = 0.99
        },
        CloseWindow = {
            SoundId = "rbxassetid://119032297766322",
            Volume = 0.66,
            PlaybackSpeed = 1
        },
        Interact = {
            SoundId = "rbxassetid://97836635159271",
            Volume = 0.5
        },
        Notice = {
            SoundId = "rbxassetid://112931486931882",
            Volume = 0.37
        }
    }
};