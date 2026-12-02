-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Carrion Raven"] = {
        Priority = 1,
        LevelAddition = 0
    }
};
local u2 = { "Arm1", "Arm2", "Arm3" };
local u3 = {
    {
        {
            Question = "\"I have a bed but never sleep, a mouth but never speak, and I run all day without a single leg. What am I?\"",
            Correct = 1,
            Answers = { "A river", "A road", "The wind" }
        },
        {
            Question = "\"The more of me you take, the more of me you leave behind. What am I?\"",
            Correct = 2,
            Answers = { "Coins", "Footsteps", "Breaths" }
        },
        {
            Question = "\"I\'m light as a feather, yet the strongest man alive can\'t hold me for long. What am I?\"",
            Correct = 3,
            Answers = { "A feather", "A shadow", "His breath" }
        },
        {
            Question = "\"I go up and never come down, however hard you pray. What am I?\"",
            Correct = 1,
            Answers = { "Your age", "A stone", "A hawk" }
        },
        {
            Question = "\"What must be broken before you can use it?\"",
            Correct = 1,
            Answers = { "An egg", "A sword", "A promise" }
        },
        {
            Question = "\"I have plenty of teeth, but I have never bitten anyone. What am I?\"",
            Correct = 2,
            Answers = { "A wolf pup", "A comb", "A bear trap" }
        },
        {
            Question = "\"I have one eye, yet I have never seen a thing. What am I?\"",
            Correct = 3,
            Answers = { "An owl", "A cyclops", "A needle" }
        },
        {
            Question = "\"I can fill a great hall, yet I take up no room at all. What am I?\"",
            Correct = 1,
            Answers = { "Light", "Water", "A crowd" }
        }
    },
    {
        {
            Question = "\"Feed me and I grow. Give me a drink and I die. What am I?\"",
            Correct = 2,
            Answers = { "A seed", "Fire", "A raven" }
        },
        {
            Question = "\"I have forests with no trees, rivers with no water, and towns with no people. What am I?\"",
            Correct = 3,
            Answers = { "A dream", "A grave", "A map" }
        },
        {
            Question = "\"You can catch me, but you can never throw me. What am I?\"",
            Correct = 1,
            Answers = { "A cold", "A fish", "A glance" }
        },
        {
            Question = "\"The one who makes me sells me. The one who buys me never uses me. The one who uses me never knows it. What am I?\"",
            Correct = 2,
            Answers = { "A crown", "A coffin", "A poison" }
        },
        {
            Question = "\"It belongs to you, yet other people use it far more than you do. What is it?\"",
            Correct = 1,
            Answers = { "Your name", "Your sword", "Your purse" }
        },
        {
            Question = "\"What can you keep, even after you have given it to someone?\"",
            Correct = 2,
            Answers = { "Your coin", "Your word", "Your blade" }
        },
        {
            Question = "\"I answer every call, though I have no mouth, and I only ever say what I am told. What am I?\"",
            Correct = 3,
            Answers = { "A bell", "A parrot", "An echo" }
        },
        {
            Question = "\"I am always on my way, but I never arrive. What am I?\"",
            Correct = 1,
            Answers = { "Tomorrow", "The tide", "Winter" }
        }
    },
    {
        {
            Question = "\"I walk on four legs at dawn, two at noon, and three at dusk. What am I?\"",
            Correct = 3,
            Answers = { "A wolf", "A stag", "A man" }
        },
        {
            Question = "\"The more of me there is, the less of anything you see. What am I?\"",
            Correct = 1,
            Answers = { "Darkness", "Gold", "A crowd" }
        },
        {
            Question = "\"Say my name and I am gone. What am I?\"",
            Correct = 2,
            Answers = { "A ghost", "Silence", "A secret" }
        },
        {
            Question = "\"I have a head and a tail but no body, and I have never drawn a breath. What am I?\"",
            Correct = 3,
            Answers = { "A worm", "A snake", "A coin" }
        },
        {
            Question = "\"Two bodies have I, joined into one. The stiller I stand, the faster I run. What am I?\"",
            Correct = 2,
            Answers = { "A river", "An hourglass", "Twins" }
        },
        {
            Question = "\"I can be cracked, I can be made, I can be told, and I can be played. What am I?\"",
            Correct = 1,
            Answers = { "A joke", "A whip", "A song" }
        },
        {
            Question = "\"I am born in fire, beaten and drowned, and only then am I trusted with a life. What am I?\"",
            Correct = 3,
            Answers = { "A loaf", "A bell", "A sword" }
        },
        {
            Question = "\"What walks all day upon its head?\"",
            Correct = 2,
            Answers = { "A bat", "A horseshoe nail", "A jester" }
        },
        {
            Question = "\"The poor have it, the rich need it, and if you eat it, you die. What is it?\"",
            Correct = 1,
            Answers = { "Nothing", "Gold", "Poison" }
        },
        {
            Question = "\"Each dawn I lie at your feet. All day I follow, however fast you run, yet the midday sun nearly kills me. What am I?\"",
            Correct = 3,
            Answers = { "The dew", "A hound", "Your shadow" }
        }
    }
};
local u4 = { {
        Beat = "Right1",
        BeatSay = "\"Correct.\"",
        Say = "\"Again? The next one is harder.\"",
        Dialogue = "A coin drops from her beak into the grass.",
        Take = "Take the coin and go",
        TakeTarget = "Coin",
        TakeBeat = "TakeCoin",
        Next = "Hear the second riddle"
    }, {
        Beat = "Right2",
        BeatSay = "\"Correct. A trinket for that one.\"",
        Say = "\"One more. The last is the hardest.\"",
        Dialogue = "Something glints as it falls. Above you, her sisters shift on the branches.",
        Take = "Take the trinket and go",
        TakeTarget = "Trinket",
        TakeBeat = "TakeTrinket",
        Next = "Hear the last riddle"
    }, {
        Beat = "Right3",
        BeatSay = "\"Correct.\"",
        Say = "\"A deal is a deal.\"",
        Dialogue = "She bows her head and tips her hoard at the post\'s foot: coins, and things taken from the dead.",
        Take = "Claim the hoard",
        TakeTarget = "Hoard",
        TakeBeat = "ClaimHoard"
    } };
local u5 = {
    Text = "Fight the flock",
    Beat = "Dive",
    Outcome = "Flock"
};
local u6 = {
    Beat = "Wrong",
    BeatSay = "\"Wrong.\"",
    Dialogue = "The branches burst into black feathers. Whatever she gave you, the flock means to take back.",
    Options = { u5 }
};
local Random_new_ret = Random.new();

local function shuffled(p7) -- Line: 87
    -- upvalues: Random_new_ret (copy)
    local v8 = {};

    for i = 1, p7 do
        table.insert(v8, i);
        local _ = i;
    end;

    for i = #v8, 2, -1 do
        local v9 = Random_new_ret:NextInteger(1, i);
        local v10 = v8[i];
        v8[i] = v8[v9];
        v8[v9] = v10;
        local _ = i;
    end;

    return v8;
end;

local function riddleOption(p11, p12) -- Line: 99
    -- upvalues: u3 (copy), Random_new_ret (copy), shuffled (copy), u2 (copy), u4 (copy), riddleOption (copy), u6 (copy)
    local v13 = u3[p11];
    local v14 = v13[Random_new_ret:NextInteger(1, #v13)];
    local v15 = {};

    for i, v in ipairs((shuffled(#v14.Answers))) do
        local v16 = {
            Text = v14.Answers[v],
            Target = u2[i]
        };

        if v == v14.Correct then
            local v17 = u4[p11];
            v16.Beat = v17.Beat;
            v16.BeatSay = v17.BeatSay;
            v16.Say = v17.Say;
            v16.Dialogue = v17.Dialogue;
            v16.Options = {
                {
                    Text = v17.Take,
                    Target = v17.TakeTarget,
                    Beat = v17.TakeBeat,
                    Outcome = "Reward" .. p11
                }
            };

            if p11 < #u3 then
                table.insert(v16.Options, riddleOption(p11 + 1, v17.Next));
            end;
        else
            v16.Beat = u6.Beat;
            v16.BeatSay = u6.BeatSay;
            v16.Dialogue = u6.Dialogue;
            v16.Options = u6.Options;
        end;

        table.insert(v15, v16);
    end;

    return {
        Target = "Raven",
        Beat = "Ask",
        Say = "\"Riddle me this...\"",
        VoteTime = 45,
        Text = p12,
        Dialogue = v14.Question,
        Options = v15
    };
end;

local function buildDialogue() -- Line: 134
    -- upvalues: riddleOption (copy), u5 (copy)
    return {
        SceneImage = "rbxassetid://79907816071954",
        Say = "\"Travellers. Play a game with me.\"",
        Dialogue = "Three riddles. Answer well and she shares what the dead leave behind. Answer badly, and her sisters get your eyes.",
        Scene = {
            Set = "RiddlingRaven"
        },
        Options = {
            riddleOption(1, "Hear the first riddle"),
            {
                Text = "Throw a rock at it",
                Target = "Rock",
                Beat = "Rock",
                BeatSay = "\"Rude.\"",
                Dialogue = "The rock goes wide. She doesn\'t even flinch, and the branches above burst into wings.",
                Options = { u5 }
            }
        }
    };
end;

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "The Riddling Raven",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 2,
    MaxProgress = 11,
    Weight = 8,
    Unique = true,
    Description = "A raven sits on a crooked signpost. It talks, and it wants to play a game.",
    NightDescription = "Something on the signpost is watching you. It just said your name.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Riddles = u3,
    BuildDialogue = buildDialogue,
    DialogueTree = buildDialogue(),
    Outcomes = {
        Reward1 = {
            NoCombat = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 25, 35 }
                } }
        },
        Reward2 = {
            NoCombat = true,
            LootTable = "RiddleTrinket",
            Items = { {
                    Item = "Gold",
                    Quantity = { 50, 70 }
                } }
        },
        Reward3 = {
            NoCombat = true,
            LootTable = "RiddleHoard",
            Items = { {
                    Item = "Gold",
                    Quantity = { 90, 120 }
                } }
        },
        Flock = {
            MinEnemies = 2
        }
    },
    EnemyData = {
        Guaranteed = { "Silvereye" },
        Flock = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 196, Name: Effect
    end
};