-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local u4 = {
    SideGap = 0.75,
    Hidden = { "Burrowed", "Submerged" },
    Moves = {
        Whirlwind = {
            Beside = 2,
            Fallback = true
        },
        DefensiveStrike = {
            Beside = 1,
            Upgrade = "WideGuard",
            Fallback = true
        },
        AimedShot = {
            Beside = 1,
            Upgrade = "PiercingShot",
            Fallback = true
        },
        Haymaker = {
            Beside = 1,
            Upgrade = "ChampionsBelt",
            Fallback = true
        },
        QuickShot = {
            Beside = 1,
            Boon = "SplitShot",
            Fallback = true
        },
        Smite = {
            Beside = 1,
            Boon = "TwofoldLight",
            Effect = "AspectWrath",
            Fallback = true
        }
    },

    Centre = function(p1) -- Line: 17, Name: Centre
        if not p1 then
            return nil;
        end;

        local Attribute = p1:GetAttribute("StageHome");

        if typeof(Attribute) == "CFrame" then
            local Attribute2 = p1:GetAttribute("StageBoxOffset");
            local v2;

            if typeof(Attribute2) == "CFrame" then
                v2 = Attribute * Attribute2 or Attribute;
            else
                v2 = Attribute;
            end;

            return v2.Position, Attribute;
        end;

        local v3 = p1.PrimaryPart or p1:FindFirstChild("HumanoidRootPart");

        if v3 then
            return v3.Position, v3.CFrame;
        end;

        return nil;
    end
};

local function flat(p5) -- Line: 31
    return Vector3.new(p5.X, 0, p5.Z);
end;

local function ranked(p6, p7) -- Line: 35
    -- upvalues: u4 (copy)
    local v8, v9 = u4.Centre(p6);

    if not v8 then
        return {};
    end;

    local RightVector = v9.RightVector;
    local Vector3_new_ret = Vector3.new(RightVector.X, 0, RightVector.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        return {};
    end;

    local Unit = Vector3_new_ret.Unit;
    local v10 = {};
    local v11 = {};

    for _, v in p7 do
        if v ~= p6 then
            local v12 = u4.Centre(v);

            if v12 then
                local v13 = v12 - v8;
                local Vector3_new_ret2 = Vector3.new(v13.X, 0, v13.Z);
                local v14 = Unit:Dot(Vector3_new_ret2);
                local v15 = {
                    Model = v,
                    Distance = Vector3_new_ret2.Magnitude,
                    Side = v14 < 0 and 1 or 2
                };
                table.insert(v10, v15);

                if math.abs(v14) >= u4.SideGap and (not v11[v15.Side] or v15.Distance < v11[v15.Side].Distance) then
                    v11[v15.Side] = v15;
                end;
            end;
        end;
    end;

    local function closer(p16, p17) -- Line: 57
        if math.abs(p16.Distance - p17.Distance) > 0.001 then
            return p16.Distance < p17.Distance;
        end;

        return p16.Side < p17.Side;
    end;

    local v18 = {};

    if v11[1] then
        table.insert(v18, v11[1]);
    end;

    if v11[2] then
        table.insert(v18, v11[2]);
    end;

    table.sort(v18, closer);
    table.sort(v10, closer);

    return v18, v10;
end;

function u4.Beside(p19, p20, p21) -- Line: 74
    -- upvalues: ranked (copy)
    local v22, v23 = ranked(p19, p20);
    local v24 = {};

    for _, v in v22 do
        table.insert(v24, v.Model);
    end;

    if #v24 == 0 and (p21 and (v23 and v23[1])) then
        table.insert(v24, v23[1].Model);
    end;

    return v24;
end;

local function decode(p25) -- Line: 86
    -- upvalues: HttpService (copy)
    if type(p25) ~= "string" or p25 == "" then
        return {};
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p25);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

function u4.Active(p26, p27) -- Line: 92
    -- upvalues: u4 (copy), decode (copy)
    local v28 = u4.Moves[p26];

    if not (v28 and p27) then
        return nil;
    end;

    if v28.Upgrade then
        local Attribute = p27:GetAttribute("Upgrades");

        if type(Attribute) ~= "string" or not table.find(string.split(Attribute, ","), v28.Upgrade) then
            return nil;
        end;
    end;

    if v28.Boon then
        local v29 = decode(p27:GetAttribute("Boons"))[v28.Boon];

        if (tonumber(v29) or 0) <= 0 then
            return nil;
        end;
    end;

    if v28.Effect and decode(p27:GetAttribute("Effects"))[v28.Effect] == nil then
        return nil;
    end;

    return v28;
end;

function u4.Standing(p30) -- Line: 104
    -- upvalues: decode (copy), u4 (copy)
    if not (p30 and (p30.Parent and p30:GetAttribute("Order"))) then
        return false;
    end;

    if p30:GetAttribute("Dead") or (p30:GetAttribute("Health") or 1) <= 0 then
        return false;
    end;

    local v31 = decode(p30:GetAttribute("Effects"));

    for _, v in u4.Hidden do
        if p30:GetAttribute(v) or v31[v] then
            return false;
        end;
    end;

    return true;
end;

function u4.Foes(p32) -- Line: 114
    -- upvalues: u4 (copy)
    local v33 = p32 or workspace:FindFirstChild("Enemies");
    local v34 = {};

    if not v33 then
        return v34;
    end;

    for _, child in v33:GetChildren() do
        if child:IsA("Model") and u4.Standing(child) then
            table.insert(v34, child);
        end;
    end;

    return v34;
end;

function u4.Hits(p35, p36, p37, p38) -- Line: 126
    -- upvalues: u4 (copy)
    local v39 = u4.Active(p35, p37);

    if not (v39 and p36) then
        return {};
    end;

    local v40 = u4.Beside(p36, p38 or u4.Foes(), v39.Fallback);

    while #v40 > v39.Beside do
        table.remove(v40);
    end;

    return v40;
end;

return u4;