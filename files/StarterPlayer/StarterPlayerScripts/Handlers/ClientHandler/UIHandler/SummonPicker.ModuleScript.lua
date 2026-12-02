-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local u1 = {};
u1.__index = u1;
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(150, 200, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(70, 66, 78);
local Color3_fromRGB_ret3 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret4 = Color3.fromRGB(118, 112, 100);
local Color3_fromRGB_ret5 = Color3.fromRGB(222, 230, 240);
local Color3_fromRGB_ret6 = Color3.fromRGB(140, 134, 124);
local TweenInfo_new_ret = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret5 = TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 3, true);
local u2 = { "Knight", "Ranger", "Caster", "Fourth", "Fifth", "Sixth", "Seventh", "Eighth" };

local function arcSpot(p3, p4) -- Line: 26
    local v5 = p3 - (p4 + 1) / 2;
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret = math.round(88 + v5 * 74);
    local v6 = math.abs(v5) - 0.5;
    local math_round_ret2 = math.round(v6);

    return UDim2_fromOffset(math_round_ret, math.max(math_round_ret2, 0) * 8);
end;

local u7 = {
    Race = true,
    More = true
};
local u8 = { "Knight", "Marksman" };
local u9 = {
    Greatsword = "Knight",
    Bulwark = "Knight",
    HeavyBow = "Marksman",
    Trapper = "Marksman"
};
local u10 = {
    EmpowerGreatsword = "Greatsword",
    EmpowerBulwark = "Bulwark",
    EmpowerHeavyBow = "HeavyBow",
    EmpowerTrapper = "Trapper"
};
local Color3_fromRGB_ret7 = Color3.fromRGB(150, 200, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(214, 236, 255);
local Color3_fromRGB_ret9 = Color3.fromRGB(111, 104, 92);
local Color3_fromRGB_ret10 = Color3.fromRGB(141, 134, 118);
local Color3_fromRGB_ret11 = Color3.fromRGB(170, 148, 255);
local Color3_fromRGB_ret12 = Color3.fromRGB(96, 86, 140);

function u1.new(p11) -- Line: 44
    -- upvalues: u1 (copy), LocalPlayer (copy), GuiService (copy), InputMode (copy)
    local u12 = setmetatable({}, u1);
    u12.UI = p11;
    u12.Open = false;
    u12.Cards = {};
    u12.Serial = 0;
    LocalPlayer:GetAttributeChangedSignal("SoulFormPins"):Connect(function() -- Line: 50
        -- upvalues: u12 (copy)
        u12.LocalPins = nil;
        u12:PaintPins();
    end);
    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 55
        -- upvalues: u12 (copy)
        if u12.Open then
            u12:PaintPins();
        end;
    end);
    InputMode.OnChanged(function() -- Line: 60
        -- upvalues: u12 (copy)
        u12:PaintPins();
    end);

    return u12;
end;

function u1.Bind(u13, p14) -- Line: 66
    -- upvalues: UserInputService (copy), u2 (copy)
    local v15;

    if p14 then
        v15 = p14:FindFirstChild("SummonPicker");
    else
        v15 = p14;
    end;

    if not v15 or u13.Frame == v15 then
        return;
    end;

    u13.Deck = p14;
    u13.Frame = v15;
    u13.Cards = {};

    if u13.OutsideClick then
        u13.OutsideClick:Disconnect();
    end;

    u13.OutsideClick = UserInputService.InputBegan:Connect(function(p16, p17) -- Line: 75
        -- upvalues: u13 (copy)
        if p17 or not u13.Open then
            return;
        end;

        if p16.UserInputType == Enum.UserInputType.MouseButton1 or p16.UserInputType == Enum.UserInputType.Touch then
            u13:Close();
            u13.UI:RefreshDeckState();
        end;
    end);

    for i, v in u2 do
        local v18 = v15:FindFirstChild(v);

        if v18 then
            local Card = v18.Card;
            local u19 = {
                Holder = v18,
                Card = Card,
                Rise = v18.Rise,
                Spot = v18.Position,
                Home = v18.Position,
                Thread = v15.Threads:FindFirstChild("Thread" .. i)
            };
            u13.Cards[i] = u19;
            u13.UI.DeckFx:Attach(Card, {
                Scale = 1.06,
                Press = 0.94,
                Frames = { Card.Border }
            });
            Card.Activated:Connect(function() -- Line: 89
                -- upvalues: u13 (copy), i (copy)
                u13:Pick(i);
            end);
            Card.MouseEnter:Connect(function() -- Line: 92
                -- upvalues: u13 (copy), u19 (copy), Card (copy)
                if not (u13.Open and u19.Action) then
                    return;
                end;

                u13.UI:ShowSkillPreview("Action", u19.Action, Card, "Above");
            end);
            Card.MouseLeave:Connect(function() -- Line: 96
                -- upvalues: u13 (copy), Card (copy)
                u13.UI:LeaveSkillPreview(Card);
            end);
            local Pin = Card:FindFirstChild("Pin");

            if Pin then
                u13.UI.DeckFx:Attach(Pin, {
                    Scale = 1.15,
                    Press = 0.88
                });
                Pin.Activated:Connect(function() -- Line: 102
                    -- upvalues: u13 (copy), i (copy)
                    u13:TogglePin(i);
                end);
                local Hit = Pin:FindFirstChild("Hit");

                if Hit then
                    Hit.Activated:Connect(function() -- Line: 107
                        -- upvalues: u13 (copy), i (copy)
                        u13:TogglePin(i);
                    end);
                end;
            end;
        end;
    end;
end;

function u1.Present(p20) -- Line: 116
    -- upvalues: LocalPlayer (copy)
    local Allies = workspace:FindFirstChild("Allies");
    local v21 = {};

    for _, v in Allies and Allies:GetChildren() or {} do
        local Attribute = v:GetAttribute("SoulKind");

        if Attribute and (v:GetAttribute("Owner") == LocalPlayer.Name and ((v:GetAttribute("Health") or 0) > 0 and not (v:GetAttribute("SoulSnuffed") or v:GetAttribute("Dead")))) then
            v21[Attribute] = true;
        end;
    end;

    return v21;
end;

function u1.Needs(p22, p23) -- Line: 129
    -- upvalues: u9 (copy), u8 (copy)
    if p23:find("MegaTwin$") then
        return { "MegaTwin" };
    end;

    if p23:find("Mega$") then
        return { "Mega" };
    end;

    if p23:find("Both$") then
        return { "Knight", "Marksman" };
    end;

    for i, v in u9 do
        if p23:find(i .. "$") then
            return { v };
        end;
    end;

    for _, v in u8 do
        if p23:find(v .. "$") then
            return { v };
        end;
    end;

    return {};
end;

function u1.PicksFor(p24, p25, p26) -- Line: 152
    -- upvalues: ReplicatedStorage (copy)
    local v27 = p26 or p24:Present();

    if p25.FusedPicks and v27.Mega then
        local v28 = {};

        for _, v in p25.FusedPicks do
            if not v:find("MegaTwin$") or v27.MegaTwin then
                table.insert(v28, v);
            end;
        end;

        return v28;
    end;

    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local v29 = p24.UI:DeckCharacter();
    local Parse = UpgradeData.Parse;

    if v29 then
        v29 = v29:GetAttribute("Upgrades");
    end;

    local v30 = Parse(v29);
    local v31 = {};

    for _, v in p25.Picks or {} do
        local v32 = ActionData[v];

        if not (v32 and (v32.NeedsUpgrade and not v30[v32.NeedsUpgrade]) or v32 and v32.BlockedByUpgrade and v30[v32.BlockedByUpgrade]) then
            table.insert(v31, v);
        end;
    end;

    return v31;
end;

function u1.Dim(p33) -- Line: 179
    local v34 = p33.UI:DeckCharacter();
    local v35;

    if v34 == nil then
        v35 = false;
    else
        v35 = v34:GetAttribute("SoulDim") == true;
    end;

    return v35;
end;

function u1.PickState(p36, p37, p38) -- Line: 184
    -- upvalues: ReplicatedStorage (copy)
    local UI = p36.UI;
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local v39 = ActionData[p37];
    local v40 = UI:DeckCharacter();
    local v41 = not UI:IsMyTurn() and UI:CanQueue();
    local v42 = v41 and UI:PlanningMana(v40) or (v40 and (v40:GetAttribute("Mana") or 0) or 0);
    local Parse = UpgradeData.Parse;

    if v40 then
        v40 = v40:GetAttribute("Upgrades");
    end;

    local v43 = Parse(v40);
    local v44;

    if v39 == nil then
        v44 = false;
    else
        v44 = UI:DeckCost(p37, v39, v43, v42).Affordable;
    end;

    local v45 = UI:GetCooldowns()[p37] or 0;
    local v46 = p38 or p36:Present();
    local v47 = true;

    for _, v in p36:Needs(p37) do
        if v47 then
            v47 = v46[v] == true;
        end;
    end;

    if v39 and (v39.PairOnly and #UI:LivingAllies() < 2) then
        v47 = false;
    end;

    local v48;

    if v44 then
        if v45 <= 0 then
            v48 = v47;
        else
            v48 = false;
        end;
    else
        v48 = v44;
    end;

    return v48, v45, v44, v47;
end;

function u1.Reason(p49, p50) -- Line: 206
    -- upvalues: ReplicatedStorage (copy), u8 (copy)
    local v51 = require(ReplicatedStorage.Data.ActionData)[p50];

    if not v51 then
        return "Not Ready";
    end;

    if v51.Choice then
        local v52 = false;
        local v53 = false;

        for _, v in v51.Picks or {} do
            local v54, _, v55 = p49:PickState(v, {});
            v52 = v52 or v55;
            v53 = v53 or v54;
        end;

        return not v53 and (v52 and "On Cooldown" or "No Mana") or nil;
    end;

    local v56 = p49:Present();

    if not (v56.Knight or (v56.Marksman or v56.Mega)) then
        return "No Dead";
    end;

    local v57 = false;
    local v58 = false;
    local v59 = {};

    for _, v in p49:PicksFor(v51, v56) do
        local v60, v61, v62, v63 = p49:PickState(v, v56);
        v57 = v57 or v62;
        v58 = v58 or v60;

        if v63 and v61 > 0 then
            for _, v2 in p49:Needs(v) do
                v59[v2] = true;
            end;
        end;
    end;

    if v58 then
        return nil;
    end;

    if not v57 then
        return "No Mana";
    end;

    if v56.Mega then
        return "On Cooldown";
    end;

    local v64 = {};
    local v65 = true;

    for _, v in u8 do
        if v56[v] then
            if v59[v] then
                table.insert(v64, v .. " on Cooldown");
            else
                v65 = false;
            end;
        else
            table.insert(v64, v .. " Fallen");
            v65 = false;
        end;
    end;

    return v65 and "Invoke on Cooldown" or (#v64 > 0 and table.concat(v64, " · ") or "Not Ready");
end;

function u1.SlotState(p66, p67, p68, p69) -- Line: 256
    -- upvalues: ReplicatedStorage (copy), u8 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v70 = require(ReplicatedStorage.Data.ActionData)[p68];

    if v70 and v70.Choice then
        local SoulPips = p67:FindFirstChild("SoulPips");

        if SoulPips then
            SoulPips.Visible = false;
        end;

        if p69 then
            p69 = p66:Reason(p68) == nil;
        end;

        return p69;
    end;

    local v71 = p66:Present();
    local SoulPips = p67:FindFirstChild("SoulPips");

    if not SoulPips then
        SoulPips = ReplicatedStorage.Storage.UI.SoulPipsTemplate:Clone();
        SoulPips.Name = "SoulPips";
        SoulPips.Parent = p67;
    end;

    for i, v in u8 do
        local v72 = SoulPips:FindFirstChild("Pip" .. i);

        if v72 then
            v72.Visible = true;
            v72.ImageColor3 = v71[v] and Color3_fromRGB_ret or Color3_fromRGB_ret2;
        end;
    end;

    if p69 then
        p69 = p66:Reason(p68) == nil;
    end;

    return p69;
end;

function u1.Place(p73) -- Line: 282
    local Deck = p73.Deck;
    local Frame = p73.Frame;
    local Slot = p73.Slot;

    if not (Deck and (Frame and (Slot and Slot.Parent))) then
        return;
    end;

    local v74 = Deck.AbsoluteSize.X / math.max(Deck.Size.X.Offset, 1);

    if v74 <= 0 then
        return;
    end;

    local v75 = (Slot.AbsolutePosition - Deck.AbsolutePosition) / v74;
    Frame.Position = UDim2.fromOffset(math.round(v75.X + Slot.Size.X.Offset / 2), (math.round(v75.Y - 2)));
    local Vector2_new_ret = Vector2.new(Frame.Size.X.Offset / 2, Frame.Size.Y.Offset);

    for _, v in p73.Cards do
        local Vector2_new_ret2 = Vector2.new(v.Home.X.Offset + 32, v.Home.Y.Offset + 98);
        local v76 = Vector2_new_ret - Vector2_new_ret2;
        local v77 = (Vector2_new_ret + Vector2_new_ret2) / 2;

        if v.Thread then
            v.Thread.Position = UDim2.fromOffset(v77.X, v77.Y);
            v.Thread.Size = UDim2.fromOffset(2, v76.Magnitude);
            local Thread = v.Thread;
            local math_atan2_ret = math.atan2(v76.Y, v76.X);
            Thread.Rotation = math.deg(math_atan2_ret) - 90;
            v.Thread.Visible = v.Action ~= nil;
        end;
    end;
end;

function u1.Refresh(p78) -- Line: 304
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy)
    if not (p78.Open and p78.Move) then
        return;
    end;

    local v79 = p78:Present();

    for _, v in p78.Cards do
        local Card = v.Card;
        local v80 = false;
        local v81 = 0;

        if v.Action and p78.Mode == "Gear" then
            local v82;
            v80, v82 = p78.UI:GearReady(v.Action);
            Card.Cost.Text = v82 and string.upper(v82) or "";
            Card.Cost.TextColor3 = Color3.fromRGB(226, 178, 112);
        elseif v.Action then
            v80, v81 = p78:PickState(v.Action, v79);
        end;

        Card.Dim.Visible = not v80;
        Card.Halo.Visible = v80;
        Card.Cooldown.Visible = v81 > 0;
        Card.Cooldown.Text = tostring(v81);
        Card.Hourglass.Visible = v81 > 0;
        Card.NameLabel.TextColor3 = v80 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
        Card.Mono.TextColor3 = v80 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(110, 104, 92);
        local v83 = v80 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;

        if v.Overcharge then
            v83 = v80 and Color3_fromRGB_ret11 or Color3_fromRGB_ret12;
        end;

        if Card.Border:GetAttribute("Base") ~= v83 then
            Card.Border:SetAttribute("Base", v83);
            Card.Border.ImageColor3 = v83;
        end;
    end;
end;

function u1.OverchargeEstimate(p84, p85) -- Line: 336
    -- upvalues: ReplicatedStorage (copy)
    local UI = p84.UI;
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local PassiveData = require(ReplicatedStorage.Data.PassiveData);
    local v86 = ActionData[p85];
    local u87 = UI:DeckCharacter();
    local v88 = not UI:IsMyTurn() and UI:CanQueue();
    local v89 = v88 and UI:PlanningMana(u87) or (u87 and (u87:GetAttribute("Mana") or 0) or 0);
    local Parse = UpgradeData.Parse;
    local v90;

    if u87 then
        v90 = u87:GetAttribute("Upgrades");
    else
        v90 = u87;
    end;

    Parse(v90);
    local v91 = UI:SpellCost(p85, v86);
    local v92 = PassiveData.Overcharging and PassiveData.Overcharging.Tuning or {
        Per = 0.02,
        Cap = 2
    };
    local v93 = (v89 - (tonumber(v91) or 0)) * 10;
    local v94 = math.floor(v93) / 10;
    local v95 = 1 + math.max(0, v94) * (v92.Per or 0.02);
    local v96 = u87 and (tonumber(u87:GetAttribute("OverchargeCapBonus")) or 0) or 0;
    local v97 = (v92.Cap or 2) + v96;
    local u98 = {};
    pcall(function() -- Line: 354
        -- upvalues: u98 (ref), u87 (copy)
        u98 = game:GetService("HttpService"):JSONDecode(u87:GetAttribute("Effects") or "{}");
    end);
    local v99;

    if type(u98) == "table" then
        v99 = u98.ArcaneCharge;
    else
        v99 = false;
    end;

    local v100;

    if type(v99) == "table" then
        v100 = (v99.Stacks or 1) >= (v92.Need or 3);
    else
        v100 = false;
    end;

    local v101 = not v100 and (u87 and u87:GetAttribute("ChargedReady")) and true or v100;

    if v101 then
        v95 = v95 * (v92.ChargedBonus or 1.25);
        v97 = (v92.ChargedCap or 2.5) + v96;
    end;

    local v102 = math.min(v95, v97) * 100;

    return math.round(v102) / 100, v89, v101;
end;

function u1.Fill(p103) -- Line: 369
    -- upvalues: ReplicatedStorage (copy), u7 (copy), u10 (copy)
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local BestiaryData = require(ReplicatedStorage.Data.BestiaryData);
    local v104 = ActionData[p103.Move];
    local v105 = v104 and (p103:PicksFor(v104) or {}) or {};
    local v106 = p103.Mode == "Overcharge";
    local v107 = u7[p103.Mode] and (p103.RacePicks or {}) or (v106 and { p103.Move, p103.Move } or v105);
    local v108 = p103.Mode == "Gear" and (p103.GearPicks or ({} or nil)) or nil;

    if v108 then
        v107 = {};

        for _, v in v108 do
            table.insert(v107, v.Action);
        end;
    end;

    local v109 = #v107;

    for i, v in p103.Cards do
        local v110 = v107[i];
        v.Action = v110;
        v.Holder.Visible = v110 ~= nil;

        if v109 == 2 then
            v.Home = UDim2.fromOffset(v.Spot.X.Offset + 37, 4);
        elseif v109 >= 4 then
            local v111 = i - (v109 + 1) / 2;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(88 + v111 * 74);
            local v112 = math.abs(v111) - 0.5;
            local math_round_ret2 = math.round(v112);
            v.Home = UDim2_fromOffset(math_round_ret, math.max(math_round_ret2, 0) * 8);
        else
            v.Home = v.Spot;
        end;

        local v113;

        if v108 and v108[i] then
            v113 = v108[i].Item or nil;
        else
            v113 = nil;
        end;

        v.GearItem = v113;
        local v114;

        if p103.Mode == "Summon" and v110 then
            v114 = u10[v110] or nil;
        else
            v114 = nil;
        end;

        v.Form = v114;

        if v110 then
            local v115 = ActionData[v110];
            local v116 = v108 and v108[i].Image or (v115.Image and (tostring(v115.Image) or "") or "");
            local v117 = v116 == "" and (BestiaryData.Icons[v110] or "") or v116;

            if v117 ~= "" and not v117:find("rbxasset") then
                v117 = "rbxassetid://" .. v117;
            end;

            local Card = v.Card;
            local v118 = v115.PickLabel or (v115.Name or v110):gsub("^Soul ", "");

            if v110:find("MegaTwin$") then
                v118 = p103.UI:MegaName("MegaTwin") or v118;
            elseif v110:find("Mega$") then
                v118 = p103.UI:MegaName() or v118;
            end;

            v.Overcharge = v106 and i == 2 and true or nil;

            if Card.Cost:GetAttribute("BaseVisible") == nil then
                Card.Cost:SetAttribute("BaseVisible", Card.Cost.Visible);
            end;

            if v106 then
                local v119, v120 = p103:OverchargeEstimate(v110);

                if v.Overcharge then
                    v118 = string.format("Overcharge\nx%.2g", v119);
                    local Cost = Card.Cost;
                    local math_floor_ret = math.floor(v120);
                    Cost.Text = tostring(math_floor_ret);
                else
                    Card.Cost.Text = tostring(v115.ManaCost or 0);
                end;

                Card.Cost.Visible = true;
            elseif v108 then
                Card.Cost.Text = "";
                Card.Cost.Visible = true;
            else
                Card.Cost.Visible = Card.Cost:GetAttribute("BaseVisible");
            end;

            Card.Key.Text = tostring(i);
            local v121;

            if v108 then
                v121 = v108[i].Glyph;
            else
                v121 = v108;
            end;

            Card.Icon.ResampleMode = v121 and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default;
            Card.Icon.ImageColor3 = v121 and Color3.fromRGB(226, 178, 112) or Color3.new(1, 1, 1);
            Card.Icon.Image = v117;
            Card.Icon.Visible = v117 ~= "";
            Card.Mono.Visible = v117 == "";
            Card.Mono.Text = p103.UI:GetSkillMonogram(v115.Name or v110);
            Card.NameLabel.Text = v118;
        end;
    end;
end;

function u1.Pins(p122) -- Line: 450
    -- upvalues: LocalPlayer (copy)
    if p122.LocalPins then
        return p122.LocalPins;
    end;

    local v123 = {};

    for i, v in string.gmatch(LocalPlayer:GetAttribute("SoulFormPins") or "", "(%a+)=(%a+)") do
        v123[i] = v;
    end;

    return v123;
end;

function u1.PaintPins(p124) -- Line: 461
    -- upvalues: u9 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret9 (copy), InputMode (copy), GuiService (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret10 (copy)
    local v125 = p124:Pins();

    for _, v in p124.Cards do
        local v126 = v.Card and v.Card:FindFirstChild("Pin");

        if v126 then
            local v127 = p124.Open and v.Form;
            local v128;

            if v127 == nil then
                v128 = false;
            else
                v128 = v127 ~= false;
            end;

            v126.Visible = v128;

            if v127 then
                local v129 = v125[u9[v127]] == v127;
                v126.ImageColor3 = v129 and Color3_fromRGB_ret7 or Color3_fromRGB_ret9;
                v126.ImageTransparency = v129 and 0.1 or 0.45;
                local Glyph = v126:FindFirstChild("Glyph");

                if Glyph then
                    local v130 = InputMode.IsGamepad();

                    if v130 then
                        if GuiService.SelectedObject == v.Card then
                            v130 = InputMode.Glyph(Enum.KeyCode.ButtonY);
                        else
                            v130 = false;
                        end;
                    end;

                    Glyph.Image = v130 or "rbxassetid://113829711181625";
                    Glyph.ImageColor3 = v130 and Color3.new(1, 1, 1) or (v129 and Color3_fromRGB_ret8 or Color3_fromRGB_ret10);
                end;
            end;

            local Hit = v126:FindFirstChild("Hit");

            if Hit then
                local v131 = v126.Visible and InputMode.IsTouch();
                Hit.Visible = v131;
            end;
        end;
    end;
end;

function u1.TogglePin(p132, p133) -- Line: 488
    -- upvalues: u9 (copy), ReplicatedStorage (copy), UserInputService (copy)
    local v134 = p132.Cards[p133];
    local Open = p132.Open;

    if Open then
        if v134 then
            v134 = v134.Form;
        end;
    else
        v134 = Open;
    end;

    if not v134 then
        return false;
    end;

    local v135 = u9[v134];
    local table_clone_ret = table.clone(p132:Pins());
    local v136 = table_clone_ret[v135] ~= v134;
    table_clone_ret[v135] = v136 and v134 and v134 or nil;
    p132.LocalPins = table_clone_ret;
    ReplicatedStorage.Remotes.PlayerRequest:FireServer("PinSoulForm", v134, v136);
    p132:PaintPins();

    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
        p132.UI:HideSkillPreview();
    end;

    return true;
end;

function u1.PinFocused(p137) -- Line: 507
    local SelectedObject = game:GetService("GuiService").SelectedObject;

    for i, v in p137.Cards do
        if v.Card and (SelectedObject == v.Card or SelectedObject == v.Card:FindFirstChild("Pin")) then
            return p137:TogglePin(i);
        end;
    end;

    return false;
end;

function u1.Toggle(p138, p139, p140) -- Line: 517
    if p138.Open then
        p138:Close();

        return;
    end;

    local v141 = p138:Reason(p139);

    if v141 then
        p138.UI:Deny(v141);

        return;
    end;

    p138:Show(p139, p140);
end;

function u1.ToggleOvercharge(p142, p143, p144) -- Line: 530
    if p142.Open then
        p142:Close();

        return;
    end;

    p142:Show(p143, p144, "Overcharge");
end;

function u1.ToggleRace(p145, p146, p147, p148) -- Line: 538
    local v149 = p148 or "Race";

    if p145.Open then
        local v150;

        if p145.Mode == v149 then
            v150 = p145.Slot == p147;
        else
            v150 = false;
        end;

        p145:Close(not v150);

        if v150 then
            return;
        end;
    end;

    p145.RacePicks = p146;
    p145:Show(v149 .. "Tab", p147, v149);
end;

function u1.ToggleGear(p151, p152, p153) -- Line: 552
    if p151.Open then
        local v154 = p151.Mode == "Gear";
        p151:Close(not v154);

        if v154 then
            return;
        end;
    end;

    p151.GearPicks = p152;
    p151:Show("GearTab", p153, "Gear");
end;

function u1.Show(u155, p156, p157, p158) -- Line: 564
    -- upvalues: TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret (copy)
    if not (u155.Frame and p157) then
        return;
    end;

    u155.Serial = u155.Serial + 1;
    u155.Open = true;
    u155.Mode = p158 or "Summon";
    u155.Move = p156;
    u155.Slot = p157;
    u155:Fill();
    u155:Place();
    u155:Refresh();
    u155:PaintPins();
    u155.UI:HideSkillPreview();
    u155.UI:PaintDeckSelection(p157, true);
    local Frame = u155.Frame;
    Frame.Visible = true;
    local UDim2_fromOffset_ret = UDim2.fromOffset(Frame.Size.X.Offset / 2 - 32, Frame.Size.Y.Offset - 32);

    for i, v in u155.Cards do
        v.Holder.Position = UDim2_fromOffset_ret;
        v.Rise.Scale = 0.35;

        if v.Thread then
            v.Thread.BackgroundTransparency = 1;
            TweenService:Create(v.Thread, TweenInfo_new_ret3, {
                BackgroundTransparency = 0.35
            }):Play();
        end;

        local Serial = u155.Serial;
        task.delay((i - 1) * 0.05, function() -- Line: 589
            -- upvalues: u155 (copy), Serial (copy), TweenService (ref), v (copy), TweenInfo_new_ret (ref)
            if u155.Serial ~= Serial then
                return;
            end;

            TweenService:Create(v.Holder, TweenInfo_new_ret, {
                Position = v.Home
            }):Play();
            TweenService:Create(v.Rise, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end);
    end;
end;

function u1.Close(u159, p160) -- Line: 597
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret4 (copy)
    if not u159.Open then
        return;
    end;

    u159.Open = false;
    u159.Serial = u159.Serial + 1;
    local Frame = u159.Frame;
    u159.UI:HideSkillPreview();

    if u159.Slot and u159.Slot.Parent then
        u159.UI:PaintDeckSelection(u159.Slot, false);
    end;

    if not Frame then
        return;
    end;

    if p160 then
        Frame.Visible = false;

        return;
    end;

    local UDim2_fromOffset_ret = UDim2.fromOffset(Frame.Size.X.Offset / 2 - 32, Frame.Size.Y.Offset - 32);

    for _, v in u159.Cards do
        TweenService:Create(v.Holder, TweenInfo_new_ret2, {
            Position = UDim2_fromOffset_ret
        }):Play();
        TweenService:Create(v.Rise, TweenInfo_new_ret2, {
            Scale = 0.35
        }):Play();

        if v.Thread then
            TweenService:Create(v.Thread, TweenInfo_new_ret4, {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;

    local Serial = u159.Serial;
    task.delay(TweenInfo_new_ret2.Time, function() -- Line: 620
        -- upvalues: u159 (copy), Serial (copy), Frame (copy)
        if u159.Serial == Serial then
            Frame.Visible = false;
        end;
    end);
end;

function u1.Shake(p161, p162) -- Line: 627
    -- upvalues: TweenService (copy), TweenInfo_new_ret5 (copy)
    local Holder = p162.Holder;
    Holder.Position = p162.Home;
    TweenService:Create(Holder, TweenInfo_new_ret5, {
        Position = p162.Home + UDim2.fromOffset(4, 0)
    }):Play();
end;

function u1.Pick(p163, p164) -- Line: 633
    local v165 = p163.Cards[p164];

    if not (p163.Open and (v165 and v165.Action)) then
        return false;
    end;

    local v166;

    if p163.Mode == "Gear" then
        v166 = p163.UI:GearReady(v165.Action);
    else
        v166 = p163:PickState(v165.Action);
    end;

    if not v166 then
        p163.UI:PlayFail();
        p163:Shake(v165);

        return true;
    end;

    local Action = v165.Action;
    local Mode = p163.Mode;
    local v167 = v165.Overcharge == true;
    p163:Close();

    if Mode == "Overcharge" then
        p163.UI:ChooseOvercharge(Action, v167);

        return true;
    end;

    if Mode == "Gear" then
        p163.UI:UseGearSkill(v165.GearItem);

        return true;
    end;

    p163.UI:SelectDeckSkill(Action);

    return true;
end;

return u1;