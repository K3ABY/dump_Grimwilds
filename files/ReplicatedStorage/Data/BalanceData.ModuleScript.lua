-- Decompiled with Potassium's decompiler.

local u5 = {
    PlayerBaseHealth = 30,
    StartingMana = 10,
    PostFightHeal = 0.125,
    CampHeal = 0.45,
    ReviveHealth = 0.4,
    RunXPScale = 0.7,
    ClassXPScale = 1.35,
    FocusMana = 15,
    BaseThreat = 100,
    MinThreat = 10,
    InitiativeRoll = 100,
    EnemyHealthMultiplier = 1.1,
    EnemyDamageMultiplier = 0.59,
    HealCap = 0.5,
    HealKnee = 0.25,
    LifestealRefHit = 10,
    LifestealCap = 0.35,
    LifestealCrit = 1.5,
    EnemyHealthPerLevel = 0.24,
    EnemyDamagePerLevel = 0.18,
    MobHealthMultiplier = 1,
    MobDamageMultiplier = 0.46,
    MobDreadDamage = 0.65,
    MobHealthPerLevel = 0.82,
    MobDamagePerLevel = 0.57,
    EnemyLevelPerEncounter = 0.6,
    EnemyLevelDelay = 1,
    EnemyLevelUpChance = 0.2,
    DreadRamp = { {
            From = 0,
            Scale = 0.5
        }, {
            From = 2,
            Scale = 0.75
        }, {
            From = 4,
            Scale = 1
        } },
    PartyScaling = { {
            Health = 1,
            Damage = 1
        }, {
            Health = 1.2,
            Damage = 1.12
        }, {
            Health = 1.25,
            Damage = 1.16
        }, {
            Health = 1.3,
            Damage = 1.2
        } },
    BossPartyScaling = { {
            Health = 0.75,
            Damage = 1
        }, {
            Health = 1.05,
            Damage = 1.2
        }, {
            Health = 1.35,
            Damage = 1.4
        }, {
            Health = 1.65,
            Damage = 1.6
        } },
    LootRolls = { 2, 1.6, 1.25, 1 },
    MaterialRolls = { 1.2, 1, 0.8, 0.65 },
    SharedGold = { 1, 0.75, 0.6, 0.5 },
    SalvageRunes = {
        Per = 10,
        Cap = 8
    },
    EnemyGoldScale = 0.3,
    MinEnemies = 2,
    BossMinEnemies = 2,
    OutnumberedScaling = {
        Health = 0.7,
        Damage = 0.75
    },
    StatCaps = {
        DodgeChance = 50,
        BlockChance = 55,
        BlockAmount = 85,
        CritChance = 55,
        CritDamage = 175
    },
    SoftKnee = {
        DodgeChance = 25,
        BlockChance = 30,
        BlockAmount = 60,
        CritChance = 30,
        CritDamage = 100
    },
    CapExempt = {
        BlockChance = { "Guard" }
    },

    Soften = function(p1, p2, p3) -- Line: 80, Name: Soften
        if p1 <= p2 then
            return p1;
        end;

        local v4 = p3 - p2;

        if v4 <= 0 then
            return math.min(p1, p3);
        end;

        return p2 + v4 * (1 - math.exp(-(p1 - p2) / v4));
    end
};

function u5.CapStat(p6, p7, p8) -- Line: 91
    -- upvalues: u5 (copy)
    local v9 = u5.StatCaps[p6];

    if not v9 then
        return p7;
    end;

    local v10 = p8 or 0;

    return u5.Soften(p7 - v10, u5.SoftKnee[p6] or v9, v9) + v10;
end;

function u5.SoftHeal(p11, p12, p13) -- Line: 101
    -- upvalues: u5 (copy)
    if not p12 or p12 <= 0 then
        return p11;
    end;

    local v14 = p12 * (p13 or u5.HealCap);
    local math_min_ret = math.min(p12 * u5.HealKnee, v14);

    return u5.Soften(p11, math_min_ret, v14);
end;

function u5.CapExemptAmount(p15, p16) -- Line: 110
    -- upvalues: u5 (copy)
    local v17 = 0;

    for _, v in ipairs(u5.CapExempt[p16] or {}) do
        v17 = v17 + (p15 and p15.Sources and (p15.Sources[v] or 0) or 0);
    end;

    return v17;
end;

function u5.GetLootRolls(p18) -- Line: 118
    -- upvalues: u5 (copy)
    return u5.LootRolls[math.clamp(p18 or 1, 1, 4)] or 1;
end;

function u5.GetSharedGold(p19) -- Line: 122
    -- upvalues: u5 (copy)
    return u5.SharedGold[math.clamp(p19 or 1, 1, 4)] or 1;
end;

function u5.GetMaterialRolls(p20) -- Line: 126
    -- upvalues: u5 (copy)
    return u5.MaterialRolls[math.clamp(p20 or 1, 1, 4)] or 1;
end;

function u5.GetPartyScaling(p21, p22, p23) -- Line: 130
    -- upvalues: u5 (copy)
    local math_clamp_ret = math.clamp(p21, 1, 4);
    local v24 = u5.PartyScaling[math_clamp_ret];
    local Health = v24.Health;
    local Damage = v24.Damage;

    if p23 then
        local v25 = u5.BossPartyScaling[math_clamp_ret];
        Health = Health * (p22 and (p22.PartyHealth and p22.PartyHealth[math_clamp_ret]) or v25.Health);
        Damage = Damage * v25.Damage;
    end;

    return Health, Damage;
end;

return u5;