-- Decompiled with Potassium's decompiler.

local u1 = {
    Tabs = { "Sound", "Combat", "Interface" },
    Options = {
        {
            Id = "Master",
            Tab = "Sound",
            Label = "Master",
            Kind = "Slider",
            Min = 0,
            Max = 100,
            Step = 5,
            Default = 100
        },
        {
            Id = "Music",
            Tab = "Sound",
            Label = "Music",
            Kind = "Slider",
            Min = 0,
            Max = 100,
            Step = 5,
            Default = 80
        },
        {
            Id = "Effects",
            Tab = "Sound",
            Label = "Effects",
            Kind = "Slider",
            Min = 0,
            Max = 100,
            Step = 5,
            Default = 80
        },
        {
            Id = "Interface",
            Tab = "Sound",
            Label = "Interface",
            Kind = "Slider",
            Min = 0,
            Max = 100,
            Step = 5,
            Default = 80
        },
        {
            Id = "Flock",
            Tab = "Sound",
            Label = "Silence the Flock",
            Kind = "Choice",
            Default = "Off",
            Choices = { "On", "Off" }
        },
        {
            Id = "Shake",
            Tab = "Combat",
            Label = "Screen shake",
            Kind = "Choice",
            Default = "Full",
            Choices = { "Full", "Reduced", "Off" }
        },
        {
            Id = "Numbers",
            Tab = "Combat",
            Label = "Damage numbers",
            Kind = "Choice",
            Default = "On",
            Choices = { "On", "Off" }
        },
        {
            Id = "Flashes",
            Tab = "Combat",
            Label = "Flashes",
            Kind = "Choice",
            Default = "Full",
            Choices = { "Full", "Reduced" }
        },
        {
            Id = "TurnAlert",
            Tab = "Combat",
            Label = "Your-turn alert",
            Kind = "Choice",
            Default = "On",
            Choices = { "On", "Off" }
        },
        {
            Id = "PhaseHud",
            Tab = "Combat",
            Label = "Boss phase HUD",
            Kind = "Choice",
            Default = "Auto",
            Choices = { "Auto", "Full", "Minimal", "Hidden" }
        },
        {
            Id = "HudSize",
            Tab = "Interface",
            Label = "HUD size",
            Kind = "Slider",
            Min = 80,
            Max = 120,
            Step = 5,
            Default = 100
        },
        {
            Id = "KeyHints",
            Tab = "Interface",
            Label = "Keybind hints",
            Kind = "Choice",
            Default = "On",
            Choices = { "On", "Off" }
        },
        {
            Id = "PadCursor",
            Tab = "Interface",
            Label = "Controller cursor",
            Kind = "Choice",
            Default = "Off",
            Choices = { "On", "Off" }
        },
        {
            Id = "Helmet",
            Tab = "Interface",
            Label = "Helmet",
            Kind = "Choice",
            Default = "Shown",
            Choices = { "Shown", "Hidden" }
        },
        {
            Id = "PlayerList",
            Tab = "Interface",
            Label = "Player list",
            Kind = "Choice",
            Default = "Open",
            Lobby = true,
            Choices = { "Open", "Folded" }
        },
        {
            Id = "Graphics",
            Tab = "Interface",
            Label = "Graphics",
            Kind = "Choice",
            Default = "Auto",
            Lobby = true,
            Choices = { "Auto", "Full", "Low" }
        },
        {
            Id = "RaceRepeats",
            Tab = "Interface",
            Label = "Duplicate races",
            Kind = "Choice",
            Default = "Off",
            Lobby = true,
            Choices = { "Off", "On" }
        },
        {
            Id = "OwnNameplate",
            Tab = "Interface",
            Label = "Own nameplate",
            Kind = "Choice",
            Default = "Hidden",
            Lobby = true,
            Choices = { "Hidden", "Shown" }
        }
    },
    ShakeScale = {
        Full = 1,
        Reduced = 0.4,
        Off = 0
    },
    FlashScale = {
        Full = 1,
        Reduced = 0.35
    },
    ById = {}
};

for _, v in u1.Options do
    u1.ById[v.Id] = v;
end;

function u1.Value(p2, p3) -- Line: 34
    if p2.Kind ~= "Slider" then
        if type(p3) == "string" and table.find(p2.Choices, p3) then
            return p3;
        end;

        return p2.Default;
    end;

    local v4 = tonumber(p3);

    if not v4 or v4 ~= v4 then
        return p2.Default;
    end;

    local v5 = math.floor(v4 / p2.Step + 0.5) * p2.Step;

    return math.clamp(v5, p2.Min, p2.Max);
end;

function u1.Clean(p6) -- Line: 49
    -- upvalues: u1 (copy)
    local v7 = type(p6) == "table" and p6 and p6 or {};
    local v8 = {};

    for _, v in u1.Options do
        v8[v.Id] = u1.Value(v, v7[v.Id]);
    end;

    return v8;
end;

function u1.Defaults() -- Line: 58
    -- upvalues: u1 (copy)
    return u1.Clean({});
end;

function u1.Publish(p9, p10) -- Line: 62
    -- upvalues: u1 (copy)
    for _, v in u1.Options do
        p9:SetAttribute("Setting" .. v.Id, p10[v.Id]);
    end;
end;

function u1.Get(p11, p12) -- Line: 68
    -- upvalues: u1 (copy)
    local v13 = u1.ById[p12];

    if v13 then
        return u1.Value(v13, p11:GetAttribute("Setting" .. p12));
    end;

    return nil;
end;

return u1;