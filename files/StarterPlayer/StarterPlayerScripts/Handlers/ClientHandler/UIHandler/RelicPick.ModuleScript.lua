-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local RelicCard = require(ReplicatedStorage.Classes.RelicCard);
local LocalPlayer = Players.LocalPlayer;
local u1 = { "Game", "SkillPreview", "StatusPreview", "ItemActions" };
local Vector2_new_ret = Vector2.new(1000, 718);
local Vector2_new_ret2 = Vector2.new(1000, 838);
local Vector2_new_ret3 = Vector2.new(165, 260);
local Color3_fromRGB_ret = Color3.fromRGB(87, 84, 82);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 98, 60);
local Color3_fromRGB_ret3 = Color3.fromRGB(240, 96, 60);
local Color3_fromRGB_ret4 = Color3.fromRGB(232, 186, 104);
local Color3_fromRGB_ret5 = Color3.fromRGB(125, 114, 106);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 226, 212);
local Color3_fromRGB_ret7 = Color3.fromRGB(224, 168, 152);
local u2 = {
    Choosing = Color3.fromRGB(255, 156, 120),
    Chose = Color3.fromRGB(169, 156, 138),
    Kept = Color3.fromRGB(169, 156, 138)
};
local u3 = {
    Choosing = "CHOOSING",
    Chose = "CHOSE",
    Kept = "KEPT",
    Declined = "DECLINED"
};

local function tween(p4, p5, p6, p7, p8, p9) -- Line: 25
    -- upvalues: TweenService (copy)
    local v10 = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out, 0, false, p9 or 0), p6);
    v10:Play();

    return v10;
end;

local function spaced(p11) -- Line: 31
    local v12 = {};

    for _, v in utf8.codes(string.upper(p11)) do
        table.insert(v12, utf8.char(v));
    end;

    return table.concat(v12, " ");
end;

local function rotate(p13, p14) -- Line: 39
    local math_rad_ret = math.rad(p14);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    return Vector2.new(p13.X * math_cos_ret - p13.Y * math_sin_ret, p13.X * math_sin_ret + p13.Y * math_cos_ret);
end;

local function bezier(p15, p16, p17, p18, p19) -- Line: 45
    local v20 = 1 - p19;

    return p15 * (v20 * v20 * v20) + p16 * (3 * v20 * v20 * p19) + p17 * (3 * v20 * p19 * p19) + p18 * (p19 * p19 * p19);
end;

local u21 = {};
u21.__index = u21;

function u21.new(p22) -- Line: 53
    -- upvalues: u21 (copy), ButtonFX (copy), ReplicatedStorage (copy)
    local u23 = setmetatable({}, u21);
    u23.Ui = p22;
    u23.Root = p22.MainUI.UI:WaitForChild("RelicPick");
    u23.Stage = u23.Root.Stage;
    u23.Fx = ButtonFX.new(u23.Root.Sounds);
    u23.Holders = {};
    u23.Chains = {};
    u23.Sag = { 40, 40, 40 };
    u23.SagGoal = { 40, 40, 40 };
    u23.Alpha = { 1, 1, 1 };
    u23.AlphaGoal = { 1, 1, 1 };
    u23.Lit = { false, false, false };
    u23.Yank = { 0, 0, 0 };
    u23.Lift = { 0, 0, 0 };
    u23.LiftGoal = { 0, 0, 0 };
    u23.IsOpen = false;
    u23.Token = nil;
    u23.Offer = nil;
    u23.Hovered = nil;
    u23.Chosen = nil;
    u23.Decided = false;
    u23.LastTighten = 0;

    for i = 1, 3 do
        local v24 = u23.Stage.Cards["Holder" .. i];
        u23.Holders[i] = v24;
        u23.Chains[i] = u23.Stage.Chains["Chain" .. i]:GetChildren();
        table.sort(u23.Chains[i], function(p25, p26) -- Line: 80
            return tonumber(p25.Name:match("%d+")) < tonumber(p26.Name:match("%d+"));
        end);
        u23:BindCard(i, v24);
        local _ = i;
    end;

    local Actions = u23.Stage.Actions;
    u23.Take = Actions.Take;
    u23.Keep = Actions.Keep;
    u23.Fx:Attach(u23.Take, {
        Scale = 1.04,
        Press = 0.95,
        HoverSound = "GildHover",
        Frames = { u23.Take.Border }
    });
    u23.SetHot = u23.Fx:Gilded(u23.Take);
    u23.Fx:Attach(u23.Keep, {
        Scale = 1.04,
        Press = 0.95,
        Frames = { u23.Keep.Frame }
    });
    u23.Take.Activated:Connect(function() -- Line: 91
        -- upvalues: u23 (copy)
        u23:Commit(true);
    end);
    u23.Keep.Activated:Connect(function() -- Line: 94
        -- upvalues: u23 (copy)
        u23:Commit(false);
    end);
    p22.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 97
        -- upvalues: u23 (copy)
        u23:Scale();
    end);
    u23:Scale();
    task.spawn(function() -- Line: 101
        -- upvalues: ReplicatedStorage (ref), u23 (copy)
        ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PlayerRequest").OnClientEvent:Connect(function(p27, ...) -- Line: 103
            -- upvalues: u23 (ref)
            if p27 == "RelicOffer" then
                u23:Open(...);

                return;
            end;

            if p27 == "RelicChosen" then
                u23:OnChosen(...);

                return;
            end;

            if p27 == "RelicOfferEnd" then
                u23:OnEnd(...);

                return;
            end;

            if p27 == "AddToStateQueue" then
                u23.HiddenHud = nil;
            end;
        end);
    end);

    return u23;
end;

function u21.Scale(p28) -- Line: 118
    local AbsoluteSize = p28.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    p28.Stage.HudScale.Scale = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
end;

function u21.Request(p29, u30) -- Line: 124
    -- upvalues: ReplicatedStorage (copy)
    local PlayerClient = p29.Ui.PlayerClient;
    local u31 = PlayerClient and PlayerClient.RequestPlayer or ReplicatedStorage.Remotes:FindFirstChild("RequestPlayer");

    if not u31 then
        return false;
    end;

    local success, result = pcall(function() -- Line: 128
        -- upvalues: u31 (copy), u30 (copy)
        return u31:InvokeServer("PickRelic", u30);
    end);

    return success and result;
end;

function u21.Choosable(p32) -- Line: 134
    return p32.IsOpen and not p32.Decided and p32.Offer ~= nil;
end;

function u21.BindCard(u33, u34, u35) -- Line: 138
    -- upvalues: TweenService (copy)
    local Button = u35.Card.Button;
    Button.MouseEnter:Connect(function() -- Line: 140
        -- upvalues: u33 (copy), u35 (copy), u34 (copy)
        if not (u33:Choosable() and u35.Visible) then
            return;
        end;

        u33:SetHover(u34);
    end);
    Button.MouseLeave:Connect(function() -- Line: 144
        -- upvalues: u33 (copy), u34 (copy)
        if u33.Hovered == u34 then
            u33:SetHover(nil);
        end;
    end);
    Button.MouseButton1Down:Connect(function() -- Line: 149
        -- upvalues: u33 (copy), u34 (copy), u35 (copy), TweenService (ref)
        if not u33:Choosable() then
            return;
        end;

        u33.LiftGoal[u34] = 4;
        TweenService:Create(u35.Pop, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.97
        }):Play();
    end);
    Button.MouseButton1Up:Connect(function() -- Line: 154
        -- upvalues: u33 (copy)
        if not u33:Choosable() then
            return;
        end;

        u33:Restyle();
    end);
    Button.Activated:Connect(function() -- Line: 158
        -- upvalues: u33 (copy), u34 (copy)
        if not u33:Choosable() then
            return;
        end;

        u33:Choose(u34);
    end);
end;

function u21.SetHover(p36, p37) -- Line: 164
    if p37 and (p37 ~= p36.Hovered and (p37 ~= p36.Chosen and os.clock() - p36.LastTighten > 0.12)) then
        p36.LastTighten = os.clock();
        p36.Fx:Play("Tighten");
    end;

    p36.Hovered = p37;
    p36:Restyle();
end;

function u21.Restyle(p38) -- Line: 173
    -- upvalues: TweenService (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy)
    local v39 = p38.Hovered or p38.Chosen;

    for i, v in p38.Holders do
        if v.Visible and not p38.Decided then
            local Card = v.Card;
            local v40 = i == p38.Hovered;
            local v41 = i == p38.Chosen;
            local v42 = v40 or v41;
            p38.LiftGoal[i] = v40 and -14 or (v41 and -10 or 0);
            TweenService:Create(v.Pop, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = v40 and 1.04 or 1
            }):Play();
            v.ZIndex = v42 and 16 or (i == 2 and 13 or 12);
            local v43;

            if v39 == nil then
                v43 = false;
            else
                v43 = not v42;
            end;

            TweenService:Create(Card.Shade, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                BackgroundTransparency = v43 and 0.62 or 1
            }):Play();
            Card.Glow.ImageColor3 = v41 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
            TweenService:Create(Card.Glow, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = v41 and 0.4 or (v40 and 0.55 or 1)
            }):Play();
            TweenService:Create(Card.Edge, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = v41 and 0.15 or 1
            }):Play();
            p38.Lit[i] = v42;
            p38.SagGoal[i] = v42 and 0 or (v39 and 90 or 40);

            if not v:GetAttribute("Landing") then
                p38.AlphaGoal[i] = v39 and not v42 and 0.55 or 1;
            end;
        end;
    end;
end;

function u21.LayChains(p44, p45) -- Line: 197
    -- upvalues: Vector2_new_ret3 (copy), Vector2_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    for i, v in p44.Chains do
        local Sag = p44.Sag;
        Sag[i] = Sag[i] + (p44.SagGoal[i] - p44.Sag[i]) * math.min(1, p45 * 9);
        local Alpha = p44.Alpha;
        Alpha[i] = Alpha[i] + (p44.AlphaGoal[i] - p44.Alpha[i]) * math.min(1, p45 * 8);
        local Lift = p44.Lift;
        Lift[i] = Lift[i] + (p44.LiftGoal[i] - p44.Lift[i]) * math.min(1, p45 * 14);
        p44.Yank[i] = math.max(0, p44.Yank[i] - p45);
        local v46 = p44.Holders[i];
        v46.Card.Position = UDim2.fromOffset(0, p44.Lift[i]);
        local Position = v46.Position;
        local Rotation = v46.Rotation;
        local Scale = v46.Pop.Scale;
        local v47 = Vector2.new(Position.X.Offset, Position.Y.Offset) + Vector2_new_ret3;
        local Vector2_new_ret4 = Vector2.new(0, (258 + p44.Lift[i]) * Scale);
        local math_rad_ret = math.rad(Rotation);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local v48 = v47 + Vector2.new(Vector2_new_ret4.X * math_cos_ret - Vector2_new_ret4.Y * math_sin_ret, Vector2_new_ret4.X * math_sin_ret + Vector2_new_ret4.Y * math_cos_ret);
        local v49 = Vector2_new_ret;
        local v50 = p44.Sag[i];
        local v51 = v49.X - v48.X;
        local v52 = i == 2 and (v50 * 0.3 or 0) or 0;
        local Vector2_new_ret5 = Vector2.new(v48.X + v51 * 0.25 + v52, v48.Y + v50);
        local Vector2_new_ret6 = Vector2.new(v49.X - v51 * 0.25 - v52, v49.Y + v50 * 0.35);
        local v53 = v;
        local v54 = i;
        local v55 = { v48 };
        local v56 = { 0 };

        for i2 = 1, 32 do
            local v57 = i2 / 32;
            local v58 = 1 - v57;
            local v59 = v48 * (v58 * v58 * v58) + Vector2_new_ret5 * (3 * v58 * v58 * v57) + Vector2_new_ret6 * (3 * v58 * v57 * v57) + v49 * (v57 * v57 * v57);
            v55[i2 + 1] = v59;
            v56[i2 + 1] = v56[i2] + (v59 - v55[i2]).Magnitude;
            local _ = i2;
        end;

        local v60 = v56[33];
        local v61;

        if p44.Yank[v54] > 0 then
            local v62 = 1 - p44.Yank[v54] / 0.28;
            v61 = v62 < 0.3 and -10 * (v62 / 0.3) or (v62 < 0.6 and -10 + 13 * ((v62 - 0.3) / 0.3) or 3 * (1 - (v62 - 0.6) / 0.4));
        else
            v61 = 0;
        end;

        local v63 = p44.Lit[v54];
        local v64 = p44.Alpha[v54];
        local v65 = #v53;
        local v66 = 1;

        for i2, v2 in v53 do
            local v67 = (i2 - 0.5) / v65 * v60;
            local v68 = v2;

            while v66 < 32 and v56[v66 + 1] < v67 do
                v66 = v66 + 1;
            end;

            local math_max_ret = math.max(v56[v66 + 1] - v56[v66], 0.001);
            local math_clamp_ret = math.clamp((v67 - v56[v66]) / math_max_ret, 0, 1);
            local v69 = v55[v66];
            local v70 = v55[v66 + 1];
            local v71 = v69:Lerp(v70, math_clamp_ret);
            local v72 = v70 - v69;
            v68.Position = UDim2.fromOffset(v71.X, v71.Y + v61);
            local math_atan2_ret = math.atan2(v72.Y, v72.X);
            v68.Rotation = math.deg(math_atan2_ret) - 90;
            v68.ImageTransparency = 1 - v64;
            v68.ImageColor3 = v63 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
            v68.Glow.ImageTransparency = v63 and (1 - v64 * 0.55 or 1) or 1;
        end;
    end;
end;

function u21.StartLoop(u73) -- Line: 251
    -- upvalues: RunService (copy)
    if u73.Loop then
        return;
    end;

    u73.Loop = RunService.Heartbeat:Connect(function(p74) -- Line: 253
        -- upvalues: u73 (copy)
        if not u73.Root.Visible then
            return;
        end;

        if u73.IsOpen then
            u73:HideHud();
        end;

        u73:LayChains(p74);
    end);
end;

function u21.StopLoop(p75) -- Line: 262
    if p75.Loop then
        p75.Loop:Disconnect();
        p75.Loop = nil;
    end;
end;

function u21.HideHud(p76) -- Line: 269
    -- upvalues: u1 (copy)
    p76.HiddenHud = p76.HiddenHud or {};

    for _, v in u1 do
        local v77 = p76.Ui.MainUI.UI:FindFirstChild(v);

        if v77 and v77.Visible then
            v77.Visible = false;
            p76.HiddenHud[v] = true;
        end;
    end;
end;

function u21.RestoreHud(p78) -- Line: 280
    local HiddenHud = p78.HiddenHud;
    p78.HiddenHud = nil;
    local PlayerClient = p78.Ui.PlayerClient;
    local v79;

    if PlayerClient == nil then
        v79 = false;
    else
        v79 = PlayerClient.State == "Game";
    end;

    for i in HiddenHud or {} do
        local v80 = p78.Ui.MainUI.UI:FindFirstChild(i);

        if v80 and (i ~= "Game" or v79) then
            v80.Visible = true;
        end;
    end;
end;

function u21.SetTake(p81, p82, p83) -- Line: 293
    local Take = p81.Take;
    Take:SetAttribute("Disabled", not p82);
    Take.Label.Text = p83;
    Take.Label.TextColor3 = p82 and Color3.fromRGB(255, 226, 168) or Color3.fromRGB(120, 110, 96);
    Take.Border.ImageColor3 = p82 and (Take.Border:GetAttribute("Base") or Color3.fromRGB(232, 186, 104)) or Color3.fromRGB(110, 102, 92);
    Take.Fill.Visible = p82;
    p81.SetHot(p82);
end;

function u21.SetInfo(p84, p85, p86) -- Line: 303
    -- upvalues: RelicCard (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy)
    local Info = p84.Stage.Info;
    local Socket = p84.Stage.Socket;
    local v87, v88 = RelicCard.Get(p85);
    local v89;

    if p86 == true then
        v89 = v87 ~= nil;
    else
        v89 = false;
    end;

    Info.GivenUp.Visible = v89;
    local v90;

    if p86 == true then
        v90 = v87 ~= nil;
    else
        v90 = false;
    end;

    Socket.Crack.Visible = v90;
    Info.Nothing.Visible = v87 == nil;
    Info.Price.Visible = v87 ~= nil;
    Info.Steps.Visible = v87 ~= nil;
    Socket.Ghost.Visible = v87 == nil;
    p84.Stage.Hang.Visible = v87 ~= nil;

    if not v87 then
        Info.Relic.Text = "Empty";
        Info.Relic.TextColor3 = Color3_fromRGB_ret5;
        Socket.Glyph.Image = "";

        return;
    end;

    Info.Relic.Text = v87.Name;
    Info.Price.Text = v88.Price or v87.Price;
    Info.Relic.TextColor3 = p86 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
    Info.Price.TextColor3 = p86 and Color3_fromRGB_ret5 or Color3_fromRGB_ret7;
    RelicCard.Steps(Info.Steps, p85, p84.Offer and p84.Offer.Dread, true);

    for _, child in Info.Steps:GetChildren() do
        if child:IsA("Frame") then
            child.Seal.ImageTransparency = p86 and 0.55 or 0;
            child.Text.TextTransparency = p86 and 0.45 or 0;
            child.Band.BackgroundTransparency = p86 and 0.7 or 0;
        end;
    end;

    Socket.Glyph.Image = v88.Glyph or "";
    Socket.Glyph.ImageColor3 = p86 and Color3_fromRGB_ret5 or RelicCard.Tint.GlyphBone;
    Socket.Glyph.ImageTransparency = p86 and 0.35 or 0;
end;

function u21.RenderParty(p91, p92) -- Line: 337
    -- upvalues: RelicCard (copy), LocalPlayer (copy), spaced (copy), u3 (copy), u2 (copy), TweenService (copy)
    local Party = p91.Stage.Party;
    local v93 = 0;
    local v94 = 0;

    for i = 1, 4 do
        local v95 = Party["Seat" .. i];
        local v96;

        if p92 then
            v96 = p92[i];
        else
            v96 = p92;
        end;

        v95.Visible = v96 ~= nil;
        local v97;

        if v96 then
            v94 = v94 + 1;
            local v98 = v96.Status or "Choosing";
            local v99 = v98 == "Kept" and not RelicCard.Get(v96.Relic) and "Declined" or v98;

            if v98 ~= "Choosing" then
                v93 = v93 + 1;
            end;

            v95.Hero.Text = v96.User == LocalPlayer.UserId and "You" or v96.Name;
            v95.Status.Text = spaced(u3[v99] or v99);
            v95.Status.TextColor3 = u2[v98] or u2.Kept;
            v95.Relic.Text = v98 == "Choosing" and "" or (RelicCard.Name(v96.Relic) or "");
            v95.Ring.Glyph.Image = v98 == "Choosing" and "" or (RelicCard.Glyph(v96.Relic) or "");
            v95.Ring.Hourglass.Visible = v98 == "Choosing";
            local Pulse = v95.Ring.Pulse;

            if Pulse:GetAttribute("Playing") == (v98 == "Choosing") then
                v97 = i;
            else
                Pulse:SetAttribute("Playing", v98 == "Choosing");

                if v98 == "Choosing" then
                    Pulse.ImageTransparency = 0.95;
                    local v100 = TweenService:Create(Pulse, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        ImageTransparency = 0.45
                    });
                    v100:Play();
                    p91.Pulses = p91.Pulses or {};
                    p91.Pulses[i] = v100;
                    v97 = i;
                else
                    if p91.Pulses and p91.Pulses[i] then
                        p91.Pulses[i]:Cancel();
                        p91.Pulses[i] = nil;
                    end;

                    Pulse.ImageTransparency = 1;
                    v97 = i;
                end;
            end;
        else
            v97 = i;
        end;
    end;

    p91.Stage.Count.Text = spaced(v93 .. " of " .. math.max(v94, 1) .. " chosen");
    p91.Party = p92;

    return v93, v94;
end;

function u21.WaitingText(p101) -- Line: 385
    -- upvalues: LocalPlayer (copy)
    for _, v in p101.Party or {} do
        if v.Status == "Choosing" and v.User ~= LocalPlayer.UserId then
            return "Waiting on " .. v.Name;
        end;
    end;

    return "Waiting on the party";
end;

function u21.Open(u102, p103) -- Line: 394
    -- upvalues: TweenService (copy), spaced (copy), RelicCard (copy)
    if type(p103) ~= "table" or type(p103.Ids) ~= "table" then
        return;
    end;

    u102.Session = (u102.Session or 0) + 1;
    u102.Offer = p103;
    u102.Token = p103.Token;
    u102.Held = p103.Held;
    u102.Hovered = nil;
    u102.Chosen = nil;
    u102.Decided = false;
    u102.IsOpen = true;
    local Stage = u102.Stage;
    local Root = u102.Root;
    u102:Scale();
    u102:HideHud();
    Root.Visible = true;
    Root.Veil.BackgroundTransparency = 1;
    TweenService:Create(Root.Veil, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0
    }):Play();
    Stage.Header.Eyebrow.Text = spaced(p103.Title or "the black shrine");
    local Value = Stage.Header.Dread.Value;
    local v104 = p103.Dread or RelicCard.Dread();
    Value.Text = "DREAD " .. tostring(v104);
    local v105 = #p103.Ids;
    local v106 = v105 == 1 and { 2 } or (v105 == 2 and { 1, 3 } or { 1, 2, 3 });
    u102.SlotIds = {};

    for i, v in v106 do
        u102.SlotIds[v] = p103.Ids[i];
    end;

    local Session = u102.Session;

    for i, v in u102.Holders do
        local v107 = u102.SlotIds[i];
        v.Visible = v107 ~= nil;
        local Attribute = v:GetAttribute("Home");
        v.Rotation = v:GetAttribute("Tilt");
        v.Pop.Scale = 1;
        v.ZIndex = i == 2 and 13 or 12;
        local LiftGoal = u102.LiftGoal;
        u102.Lift[i] = 0;
        LiftGoal[i] = 0;
        u102.Lit[i] = false;
        u102.Yank[i] = 0;
        local v108 = i;
        local u109 = v;

        for _, v2 in u102.Chains[i] do
            v2.Visible = v107 ~= nil;
        end;

        if v107 then
            RelicCard.Fill(u109.Card, v107, {
                Dread = p103.Dread
            });
            u109.Card.Shade.BackgroundTransparency = 1;
            u109.Card.Glow.ImageTransparency = 1;
            u109.Position = Attribute - UDim2.fromOffset(0, 700);
            TweenService:Create(u109, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.08 * v108 or 0), {
                Position = Attribute
            }):Play();
            local SagGoal = u102.SagGoal;
            u102.Sag[v108] = 40;
            SagGoal[v108] = 40;
            local AlphaGoal = u102.AlphaGoal;
            u102.Alpha[v108] = 0;
            AlphaGoal[v108] = 0;
            u109.Card.Edge.ImageTransparency = 1;
            u109:SetAttribute("Landing", true);
            task.delay(0.45 + 0.08 * v108, function() -- Line: 443
                -- upvalues: u109 (copy), u102 (copy), Session (copy)
                u109:SetAttribute("Landing", nil);

                if u102.Session == Session and not u102.Decided then
                    u102:Restyle();
                end;
            end);
        end;
    end;

    local Socket = Stage.Socket;
    Socket.Position = UDim2.fromOffset(940, 778);
    Socket.Rotation = 0;
    Socket.Glow.ImageTransparency = 1;
    Socket.Ring.ImageTransparency = 0;
    local Info = Stage.Info;
    Info.Position = UDim2.fromOffset(556, 742);
    Info.Rotation = 0;

    for _, descendant in Info:GetDescendants() do
        if descendant:IsA("TextLabel") then
            descendant.TextTransparency = 0;
        end;
    end;

    local Hang = Stage.Hang;
    Hang.Link1.Rotation = 0;
    Hang.Link2.Position = UDim2.fromOffset(0, 28);
    Hang.Link2.Rotation = 0;
    Hang.Link1.ImageTransparency = 0;
    Hang.Link2.ImageTransparency = 0;
    u102:SetInfo(u102.Held, false);
    local Actions = Stage.Actions;
    Actions.Visible = true;
    Actions.Hint.Text = spaced(v105 == 1 and "take the card" or "choose a card");
    u102.Keep.Visible = true;
    u102.Keep.Row.Label.Text = RelicCard.Get(u102.Held) and ("Keep " .. RelicCard.Name(u102.Held) or "Decline") or "Decline";
    u102:SetTake(false, "Take");
    Stage.Waiting.Visible = false;
    u102:RenderParty(p103.Party);
    u102:StartTimer(p103.Time or 0);
    u102:StartLoop();
    u102:Restyle();
end;

function u21.StartTimer(u110, p111) -- Line: 484
    -- upvalues: TweenService (copy)
    local Timer = u110.Stage.Timer;
    Timer.Visible = p111 > 0;

    if p111 <= 0 then
        return;
    end;

    local Session = u110.Session;
    local u112 = os.clock() + p111;
    task.spawn(function() -- Line: 490
        -- upvalues: u110 (copy), Session (copy), u112 (copy), Timer (copy), TweenService (ref)
        local v113 = nil;

        while u110.Session == Session and u110.IsOpen do
            local v114 = u112 - os.clock();
            local math_ceil_ret = math.ceil(v114);
            local math_max_ret = math.max(0, math_ceil_ret);

            if math_max_ret ~= v113 then
                Timer.Value.Text = tostring(math_max_ret);
                Timer.Value.TextColor3 = math_max_ret <= 5 and Color3.fromRGB(255, 140, 110) or Color3.fromRGB(227, 220, 203);

                if math_max_ret <= 5 and (math_max_ret > 0 and not u110.Decided) then
                    u110.Fx:Play("Tick");
                    Timer.Pop.Scale = 1.12;
                    TweenService:Create(Timer.Pop, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        Scale = 1
                    }):Play();
                    v113 = math_max_ret;
                else
                    v113 = math_max_ret;
                end;
            end;

            if math_max_ret <= 0 then
                break;
            end;

            task.wait(0.1);
        end;
    end);
end;

function u21.Choose(p115, p116) -- Line: 510
    -- upvalues: RelicCard (copy)
    local v117 = p115.SlotIds and p115.SlotIds[p116];

    if not v117 then
        return;
    end;

    local v118 = p115.Chosen ~= p116;
    p115.Chosen = p116;
    p115.Fx:Play("Click");

    if v118 then
        p115.Fx:Play("Yank");
        p115.Yank[p116] = 0.28;

        if RelicCard.Get(p115.Held) then
            p115.Fx:Play("Crack");
        end;
    end;

    p115:SetInfo(p115.Held, true);
    p115:SetTake(true, "Take " .. RelicCard.Name(v117));
    p115.Stage.Actions.Hint.Text = "";
    p115:Restyle();
end;

function u21.Commit(p119, p120) -- Line: 529
    if not p119:Choosable() then
        return;
    end;

    if p120 and not p119.Chosen then
        return;
    end;

    local v121;

    if p120 then
        v121 = p119.SlotIds[p119.Chosen] or false;
    else
        v121 = false;
    end;

    p119.Decided = true;

    if p119:Request({
        Token = p119.Token,
        Id = v121
    }) then
        if p120 then
            p119:PlayTake(p119.Chosen, v121);

            return;
        end;

        p119:PlayKeep();

        return;
    end;

    p119.Decided = false;
    p119.Fx:Play("Denied");
end;

function u21.DropCard(u122, p123, p124) -- Line: 547
    -- upvalues: TweenService (copy)
    local u125 = u122.Holders[p123];

    if not u125.Visible then
        return;
    end;

    u122.SagGoal[p123] = 260;
    u122.AlphaGoal[p123] = 0;
    u122.Lit[p123] = false;
    local v126 = {
        Position = u125.Position + UDim2.fromOffset(0, 120),
        Rotation = u125.Rotation + 6
    };
    TweenService:Create(u125, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, p124 or 0 or 0), v126):Play();
    TweenService:Create(u125.Card.Shade, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, p124 or 0 or 0), {
        BackgroundTransparency = 0
    }):Play();
    TweenService:Create(u125.Card.Glow, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(u125.Card.Edge, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    local Session = u122.Session;
    task.delay(0.62 + (p124 or 0), function() -- Line: 558
        -- upvalues: u122 (copy), Session (copy), u125 (copy)
        if u122.Session == Session then
            u125.Visible = false;
        end;
    end);
end;

function u21.Settle(u127, p128) -- Line: 565
    -- upvalues: TweenService (copy)
    local Stage = u127.Stage;
    local Socket = Stage.Socket;
    local Session = u127.Session;
    Socket.Position = UDim2.fromOffset(940, 778);
    Socket.Rotation = 0;
    Socket.Ring.ImageTransparency = 0;
    Stage.Info.Position = UDim2.fromOffset(556, 742);
    Stage.Info.Rotation = 0;

    for _, descendant in Stage.Info:GetDescendants() do
        if descendant:IsA("TextLabel") then
            descendant.TextTransparency = 0;
        end;
    end;

    u127.Held = p128;
    u127:SetInfo(p128, false);
    Stage.Hang.Visible = true;
    Stage.Hang.Link1.Rotation = 0;
    Stage.Hang.Link1.ImageTransparency = 0;
    Stage.Hang.Link2.Position = UDim2.fromOffset(0, 28);
    Stage.Hang.Link2.Rotation = 0;
    Stage.Hang.Link2.ImageTransparency = 0;
    Socket.Glow.ImageTransparency = 0.35;
    local Flash = Socket.Flash;
    Flash.ImageTransparency = 0.05;
    Flash.Pop.Scale = 0.4;
    TweenService:Create(Flash.Pop, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1.7
    }):Play();
    TweenService:Create(Flash, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    u127.Fx:Play("LockIn");
    task.delay(1.2, function() -- Line: 594
        -- upvalues: u127 (copy), Session (copy), Socket (copy), TweenService (ref)
        if u127.Session == Session then
            TweenService:Create(Socket.Glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0.7
            }):Play();
        end;
    end);
end;

function u21.PlayTake(u129, u130, u131) -- Line: 601
    -- upvalues: RelicCard (copy), TweenService (copy), Vector2_new_ret2 (copy), Vector2_new_ret3 (copy)
    local Stage = u129.Stage;
    local Session = u129.Session;
    Stage.Actions.Visible = false;
    u129.Hovered = nil;

    if u130 ~= 1 then
        u129:DropCard(1, 0);
    end;

    if u130 ~= 2 then
        u129:DropCard(2, 0);
    end;

    if u130 ~= 3 then
        u129:DropCard(3, 0);
    end;

    u129.Fx:Play("Fall");

    if RelicCard.Get(u129.Held) ~= nil then
        local Hang = Stage.Hang;
        u129.Fx:Play("Snap");
        local Link2 = Hang.Link2;
        local v132 = {
            Rotation = 50,
            ImageTransparency = 1,
            Position = UDim2.fromOffset(16, 178)
        };
        TweenService:Create(Link2, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v132):Play();
        TweenService:Create(Hang.Link1, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Rotation = -14
        }):Play();
        local Socket = Stage.Socket;
        local v133 = {
            Rotation = 10,
            Position = Socket.Position + UDim2.fromOffset(0, 170)
        };
        TweenService:Create(Socket, TweenInfo.new(0.7, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v133):Play();
        TweenService:Create(Socket.Ring, TweenInfo.new(0.7, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
        TweenService:Create(Socket.Glyph, TweenInfo.new(0.7, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
        local Info = Stage.Info;
        local v134 = {
            Rotation = 10,
            Position = Stage.Info.Position + UDim2.fromOffset(0, 170)
        };
        TweenService:Create(Info, TweenInfo.new(0.7, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v134):Play();

        for _, descendant in Stage.Info:GetDescendants() do
            if descendant:IsA("TextLabel") then
                TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    TextTransparency = 1
                }):Play();
            end;
        end;

        Stage.Info.GivenUp.Visible = false;
        Stage.Socket.Crack.Visible = false;
        task.delay(0.7, function() -- Line: 630
            -- upvalues: u129 (copy), Session (copy)
            if u129.Session == Session then
                u129.Fx:Play("Thud");
            end;
        end);
    end;

    local u135 = u129.Holders[u130];
    u129.SagGoal[u130] = -6;
    local u136 = Vector2_new_ret2 - Vector2_new_ret3;
    task.delay(0.15, function() -- Line: 639
        -- upvalues: u129 (copy), Session (copy), u130 (copy), u135 (copy), u136 (copy), TweenService (ref)
        if u129.Session ~= Session then
            return;
        end;

        u129.AlphaGoal[u130] = 0;
        local v137 = {
            Rotation = 0,
            Position = UDim2.fromOffset(u136.X, u136.Y)
        };
        TweenService:Create(u135, TweenInfo.new(0.5, Enum.EasingStyle.Cubic or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v137):Play();
        TweenService:Create(u135.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Cubic or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.16
        }):Play();
        TweenService:Create(u135.Card.Glow, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
        task.delay(0.5, function() -- Line: 645
            -- upvalues: u129 (ref), Session (ref), u135 (ref)
            if u129.Session == Session then
                u135.Visible = false;
            end;
        end);
    end);
    task.delay(0.9, function() -- Line: 651
        -- upvalues: u129 (copy), Session (copy), u131 (copy)
        if u129.Session ~= Session then
            return;
        end;

        u129:Settle(u131);
        u129:ShowWaiting();
    end);
end;

function u21.PlayKeep(u138) -- Line: 658
    -- upvalues: TweenService (copy)
    local Session = u138.Session;
    u138.Stage.Actions.Visible = false;
    u138.Hovered = nil;
    u138.Chosen = nil;
    u138:DropCard(1, 0);
    u138:DropCard(2, 0.05);
    u138:DropCard(3, 0.1);
    u138.Fx:Play("Fall");
    u138:SetInfo(u138.Held, false);
    local Socket = u138.Stage.Socket;
    Socket.Glow.ImageTransparency = 1;
    TweenService:Create(Socket.Glow, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.35
    }):Play();
    task.delay(0.6, function() -- Line: 671
        -- upvalues: u138 (copy), Session (copy), Socket (copy), TweenService (ref)
        if u138.Session == Session then
            u138:ShowWaiting();
            TweenService:Create(Socket.Glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0.7
            }):Play();
        end;
    end);
end;

function u21.ShowWaiting(p139) -- Line: 679
    -- upvalues: TweenService (copy)
    local Waiting = p139.Stage.Waiting;
    Waiting.Text = p139:WaitingText();
    Waiting.Visible = true;
    Waiting.TextTransparency = 1;
    TweenService:Create(Waiting, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        TextTransparency = 0
    }):Play();
end;

function u21.OnChosen(p140, p141, p142, p143, p144, p145) -- Line: 687
    -- upvalues: LocalPlayer (copy)
    if p141 ~= p140.Token or not p140.IsOpen then
        return;
    end;

    p140:RenderParty(p145);

    if p142 == LocalPlayer.UserId and not p140.Decided then
        p140.Decided = true;

        if p143 then
            local v146 = 2;

            for i, v in p140.SlotIds or {} do
                if v == p143 then
                    v146 = i;
                end;
            end;

            p140:PlayTake(v146, p143);
        else
            p140:PlayKeep();
        end;
    end;

    if p140.Stage.Waiting.Visible then
        p140.Stage.Waiting.Text = p140:WaitingText();
    end;
end;

function u21.OnEnd(p147, p148) -- Line: 709
    if p148 ~= p147.Token then
        return;
    end;

    p147:Close();
end;

function u21.Close(u149) -- Line: 714
    -- upvalues: TweenService (copy)
    if not u149.IsOpen then
        return;
    end;

    u149.IsOpen = false;
    u149.Session = (u149.Session or 0) + 1;
    local Session = u149.Session;
    local Root = u149.Root;
    TweenService:Create(Root.Veil, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    u149:DropCard(1, 0);
    u149:DropCard(2, 0);
    u149:DropCard(3, 0);
    task.delay(0.4, function() -- Line: 724
        -- upvalues: u149 (copy), Session (copy), Root (copy)
        if u149.Session ~= Session then
            return;
        end;

        Root.Visible = false;
        u149:StopLoop();
        u149:RestoreHud();
        u149.Offer = nil;
        u149.Token = nil;

        for _, v in u149.Pulses or {} do
            v:Cancel();
        end;

        u149.Pulses = nil;

        for i = 1, 4 do
            local v150 = u149.Stage.Party["Seat" .. i];
            v150.Ring.Pulse:SetAttribute("Playing", nil);
            v150.Ring.Pulse.ImageTransparency = 1;
            local _ = i;
        end;
    end);
end;

return u21;