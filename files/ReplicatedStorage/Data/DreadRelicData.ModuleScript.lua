-- Decompiled with Potassium's decompiler.

local u1 = {
    Steps = { 15, 25 },
    PlaceholderIcon = "",
    Order = { "DomainNail", "BreakersSeal", "LastWick", "VowRing", "CrownOfThorns", "GraveWax", "Shroudstone", "HuntsmansSnare", "LamplessLamp" },
    Relics = {
        DomainNail = {
            Name = "Domain Nail",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://133896944821258",
            Effect = "Your first hit of 20% of a boss\'s max health in a fight breaks its domain for 2 rounds.",
            Price = "Domain marks always pick you first.",
            Values = {
                Share = 20,
                Rounds = 2,
                Bias = 100,
                Stagger = false
            },
            Steps = { {
                    Dread = 15,
                    Text = "Breaks for 3 rounds.",
                    Values = {
                        Rounds = 3
                    }
                }, {
                    Dread = 25,
                    Text = "And the boss is Staggered.",
                    Values = {
                        Stagger = true
                    }
                } }
        },
        BreakersSeal = {
            Name = "Breaker\'s Seal",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://111553134295199",
            Effect = "Breaking any wind-up refunds the move\'s mana and makes your next move cost none.",
            Price = "Guard\'s cooldown is 1 longer.",
            Values = {
                GuardExtra = 1,
                Bonus = 0,
                BonusTurns = 0,
                PartyRefund = false
            },
            Steps = { {
                    Dread = 15,
                    Text = "Also +15% damage for 2 turns.",
                    Values = {
                        Bonus = 15,
                        BonusTurns = 2
                    }
                }, {
                    Dread = 25,
                    Text = "The refund goes to the whole party.",
                    Values = {
                        PartyRefund = true
                    }
                } }
        },
        LastWick = {
            Name = "Last Wick",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://96613821587799",
            Effect = "Once a fight, a lethal hit leaves you at 1 health instead; you\'re Staggered on your next turn.",
            Price = "12% less max health.",
            Values = {
                HealthCut = 12,
                Stagger = true,
                CampHeal = 0
            },
            Steps = { {
                    Dread = 15,
                    Text = "Not Staggered.",
                    Values = {
                        Stagger = false
                    }
                }, {
                    Dread = 25,
                    Text = "Once between camps it heals you 25% instead.",
                    Values = {
                        CampHeal = 25
                    }
                } }
        },
        VowRing = {
            Name = "Vow Ring",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://108893178837252",
            Effect = "+1% damage and +0.5% max health for every point of the run\'s Dread, up to Dread 25.",
            Price = "Enemies favour you (+200 threat).",
            Values = {
                DamagePer = 1,
                HealthPer = 0.5,
                BlockPer = 0,
                Threat = 200,
                DreadCap = 25
            },
            Steps = { {
                    Dread = 15,
                    Text = "Also +0.5% block per point.",
                    Values = {
                        BlockPer = 0.5
                    }
                }, {
                    Dread = 25,
                    Text = "The threat is gone.",
                    Values = {
                        Threat = 0
                    }
                } }
        },
        CrownOfThorns = {
            Name = "Crown of Thorns",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://76152062566228",
            Effect = "Each Dread-touched elite you kill gives +4% damage for the run (5 stacks).",
            Price = "Dread affixes roll more often for the whole party.",
            Values = {
                DamagePer = 4,
                Cap = 5,
                HealthPer = 0,
                AffixScale = 1.5
            },
            Steps = { {
                    Dread = 15,
                    Text = "7 stacks.",
                    Values = {
                        Cap = 7
                    }
                }, {
                    Dread = 25,
                    Text = "And each stack also gives +1% max health.",
                    Values = {
                        HealthPer = 1
                    }
                } }
        },
        GraveWax = {
            Name = "Grave Wax",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://84055409384502",
            Effect = "Statuses you apply last a turn longer.",
            Price = "Statuses on you last a turn longer.",
            Values = {
                Extra = 1,
                PriceExtra = 1,
                Spread = false,
                PriceOver = 0
            },
            Steps = { {
                    Dread = 15,
                    Text = "Your first status each fight also hits a second enemy.",
                    Values = {
                        Spread = true
                    }
                }, {
                    Dread = 25,
                    Text = "The price only counts for debuffs over 2 turns.",
                    Values = {
                        PriceOver = 2
                    }
                } }
        },
        Shroudstone = {
            Name = "Shroudstone",
            Source = "Event",
            Final = true,
            Icon = "rbxassetid://140289668660099",
            Effect = "Enemies can\'t target you in the first round of a fight.",
            Price = "You act last in the first round.",
            Values = {
                HiddenRounds = 1,
                ActLast = true,
                Dodge = 0
            },
            Steps = { {
                    Dread = 15,
                    Text = "Also 10% dodge in round 2.",
                    Values = {
                        Dodge = 10
                    }
                }, {
                    Dread = 25,
                    Text = "And you act normally.",
                    Values = {
                        ActLast = false
                    }
                } }
        },
        HuntsmansSnare = {
            Name = "Huntsman\'s Snare",
            Source = "Pursuer",
            Pursuer = "Forest",
            Final = false,
            Icon = "rbxassetid://75964549112447",
            Effect = "Your first hit each fight Roots its target for a turn.",
            Price = "You can\'t be cleansed of Rooted.",
            Values = {
                RootLength = 2,
                Taken = 0
            },
            Steps = { {
                    Dread = 15,
                    Text = "Roots for 2.",
                    Values = {
                        RootLength = 3
                    }
                }, {
                    Dread = 25,
                    Text = "The Rooted target takes +15% from everyone.",
                    Values = {
                        Taken = 15
                    }
                } }
        },
        LamplessLamp = {
            Name = "The Lampless Lamp",
            Source = "Pursuer",
            Pursuer = "HollowBelow",
            Final = false,
            Icon = "rbxassetid://75941624295946",
            Effect = "Enemies that act last in a round take +20% from you.",
            Price = "You can\'t Guard on the first round of a fight.",
            Values = {
                Bonus = 20,
                NoGuardRounds = 1,
                GloomDodge = 0
            },
            Steps = { {
                    Dread = 15,
                    Text = "+25%.",
                    Values = {
                        Bonus = 25
                    }
                }, {
                    Dread = 25,
                    Text = "And Gloom fights give you +10% dodge.",
                    Values = {
                        GloomDodge = 10
                    }
                } }
        }
    },
    Cards = {
        DomainNail = {
            Glyph = "rbxassetid://133896944821258",
            Stamp = "rbxassetid://115361811868764",
            Effect = "Hit a boss for 20% of its health: its domain breaks for 2 rounds.",
            Price = "Domain marks pick you first.",
            Hint = "A Dread event",
            Steps = { "Breaks for 3 rounds", "The boss is Staggered" }
        },
        BreakersSeal = {
            Glyph = "rbxassetid://111553134295199",
            Stamp = "rbxassetid://117561303345165",
            Effect = "Break a wind-up: its mana comes back and your next move is free.",
            Price = "Guard\'s cooldown is 1 longer.",
            Hint = "A Dread event",
            Steps = { "+15% damage for 2 turns", "The whole party gets the refund" }
        },
        LastWick = {
            Glyph = "rbxassetid://96613821587799",
            Stamp = "rbxassetid://78767018285946",
            Effect = "Once a fight, a lethal hit leaves you at 1 health. You\'re Staggered next turn.",
            Price = "12% less max health.",
            Hint = "A zone final at Dread 15+",
            Steps = { "Not Staggered", "Once between camps, heal 25% instead" }
        },
        VowRing = {
            Glyph = "rbxassetid://108893178837252",
            Stamp = "rbxassetid://89642147598983",
            Effect = "+1% damage and +0.5% max health per point of Dread, up to 25.",
            Price = "Enemies favour you.",
            Hint = "A Dread event",
            Steps = { "+0.5% block per Dread", "Enemies stop favouring you" }
        },
        CrownOfThorns = {
            Glyph = "rbxassetid://76152062566228",
            Stamp = "rbxassetid://118781082429940",
            Effect = "Each Dread-touched elite you kill gives +4% damage for the run (up to 5).",
            Price = "Dread affixes roll more often for the party.",
            Hint = "A zone final at Dread 15+",
            Steps = { "Up to 7 stacks", "Each stack also gives +1% max health" }
        },
        GraveWax = {
            Glyph = "rbxassetid://84055409384502",
            Stamp = "rbxassetid://134911460056416",
            Effect = "Statuses you apply last a turn longer.",
            Price = "Statuses on you last a turn longer.",
            Hint = "A Dread event",
            Steps = { "Your first status also hits a second enemy", "The price only counts for debuffs over 2 turns" }
        },
        Shroudstone = {
            Glyph = "rbxassetid://140289668660099",
            Stamp = "rbxassetid://75177292729305",
            Effect = "Enemies can\'t target you in the first round.",
            Price = "You act last in the first round.",
            Hint = "A Dread event",
            Steps = { "+10% dodge in round 2", "You act in your normal order" }
        },
        HuntsmansSnare = {
            Glyph = "rbxassetid://75964549112447",
            Stamp = "rbxassetid://139132111552840",
            Effect = "Your first hit each fight Roots its target for a turn.",
            Price = "You can\'t be cleansed of Rooted.",
            Hint = "The hunter, in the Grimwood",
            Steps = { "Roots for 2 turns", "The Rooted target takes +15% from everyone" }
        },
        LamplessLamp = {
            Glyph = "rbxassetid://75941624295946",
            Stamp = "rbxassetid://137250473406581",
            Effect = "Enemies that act last in a round take +20% from you.",
            Price = "You can\'t Guard in the first round.",
            Hint = "The Lampless, in the Hollow",
            Steps = { "+25% instead", "Gloom fights give you +10% dodge" }
        }
    }
};

function u1.Card(p2) -- Line: 152
    -- upvalues: u1 (copy)
    return type(p2) == "string" and u1.Cards[p2] or nil;
end;

function u1.Get(p3) -- Line: 156
    -- upvalues: u1 (copy)
    return type(p3) == "string" and u1.Relics[p3] or nil;
end;

function u1.StepAt(p4) -- Line: 160
    -- upvalues: u1 (copy)
    local v5 = 0;

    for _, v in ipairs(u1.Steps) do
        if v <= (p4 or 0) then
            v5 = v;
        end;
    end;

    return v5;
end;

function u1.Value(p6, p7, p8) -- Line: 170
    -- upvalues: u1 (copy)
    local v9 = u1.Get(p6);

    if not v9 then
        return nil;
    end;

    local v10 = v9.Values[p7];

    for _, v in ipairs(v9.Steps) do
        if (p8 or 0) >= v.Dread and v.Values[p7] ~= nil then
            v10 = v.Values[p7];
        end;
    end;

    return v10;
end;

function u1.Describe(p11, p12) -- Line: 182
    -- upvalues: u1 (copy)
    local v13 = u1.Get(p11);

    if not v13 then
        return "";
    end;

    local v14 = { v13.Effect };

    for _, v in ipairs(v13.Steps) do
        if p12 == nil or v.Dread <= p12 then
            table.insert(v14, "Dread " .. v.Dread .. ": " .. v.Text);
        end;
    end;

    table.insert(v14, "Price: " .. v13.Price);

    return table.concat(v14, "\n");
end;

function u1.Passive(p15) -- Line: 195
    return "DreadRelic" .. p15;
end;

return u1;