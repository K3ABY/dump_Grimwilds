-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RelicCard = require(ReplicatedStorage.Classes.RelicCard);
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 13
    -- upvalues: u1 (copy)
    local u3 = setmetatable({}, u1);
    u3.Ui = p2;
    u3.Tip = p2.MainUI.UI:WaitForChild("RelicTip");
    u3.Bound = setmetatable({}, {
        __mode = "k"
    });
    u3.TipOwner = nil;
    u3.TipToken = 0;
    u3.Queued = false;
    p2.MainUI.UI:WaitForChild("Game"):WaitForChild("Party").ChildAdded:Connect(function() -- Line: 22
        -- upvalues: u3 (copy)
        u3:Queue();
    end);
    task.spawn(function() -- Line: 25
        -- upvalues: u3 (copy)
        while true do
            task.wait(1);
            u3:Refresh();
        end;
    end);

    return u3;
end;

function u1.Queue(u4) -- Line: 34
    if u4.Queued then
        return;
    end;

    u4.Queued = true;
    task.defer(function() -- Line: 37
        -- upvalues: u4 (copy)
        u4.Queued = false;
        u4:Refresh();
    end);
end;

function u1.Refresh(p5) -- Line: 43
    local Party = p5.Ui.MainUI.UI.Game.Party;

    for i, v in p5.Ui.CombatCards or {} do
        if typeof(i) == "Instance" and (v and v.Parent == Party) then
            p5:Stamp(i, v);
        end;
    end;
end;

function u1.Stamp(u6, p7, p8) -- Line: 52
    -- upvalues: RelicCard (copy), TweenService (copy)
    local Header = p8:FindFirstChild("Header");
    local u9;

    if Header then
        u9 = Header:FindFirstChild("DreadStamp");
    else
        u9 = Header;
    end;

    if not u9 then
        return;
    end;

    if not u6.Bound[u9] then
        u6.Bound[u9] = true;
        u9.MouseEnter:Connect(function() -- Line: 58
            -- upvalues: u6 (copy), u9 (copy)
            u6:ShowTip(u9);
        end);
        u9.MouseLeave:Connect(function() -- Line: 61
            -- upvalues: u6 (copy), u9 (copy)
            u6:HideTip(u9, 0.2);
        end);
        u9.Activated:Connect(function() -- Line: 64
            -- upvalues: u6 (copy), u9 (copy)
            if u6.TipOwner == u9 and u6.Tip.Visible then
                u6:HideTip(u9, 0);

                return;
            end;

            u6:ShowTip(u9);
            u6:HideTip(u9, 2.5);
        end);
        p7:GetAttributeChangedSignal("DreadRelic"):Connect(function() -- Line: 72
            -- upvalues: u6 (copy)
            u6:Queue();
        end);
    end;

    local Attribute = p7:GetAttribute("DreadRelic");
    local v10 = RelicCard.Get(Attribute);
    local Visible = u9.Visible;
    u9.Visible = v10 ~= nil;
    u9:SetAttribute("Relic", v10 and Attribute and Attribute or nil);

    if not v10 then
        if u6.TipOwner == u9 then
            u6:HideTip(u9, 0);
        end;

        return;
    end;

    u9.Glyph.Image = RelicCard.Stamp(Attribute);
    local NameLabel = Header.NameLabel;
    local v11 = RelicCard.Width(NameLabel.Text, NameLabel.FontFace, NameLabel.TextSize);
    local Level = Header:FindFirstChild("Level");
    local v12 = Level and (Header.AbsoluteSize.X > 0 and (Level.AbsolutePosition.X - Header.AbsolutePosition.X) / math.max(Header.AbsoluteSize.X / Header.Size.X.Offset, 0.01) or 200) or 200;
    local v13 = NameLabel.Position.X.Offset + math.min(v11, NameLabel.Size.X.Offset) + 6;
    local math_min_ret = math.min(v13, v12 - 30);
    u9.Position = UDim2.new(0, math.round(math_min_ret), 0.5, 0);

    if not Visible then
        u9.Pop.Scale = 1.6;
        TweenService:Create(u9.Pop, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;
end;

function u1.FillTip(p14, p15) -- Line: 100
    -- upvalues: RelicCard (copy)
    local Tip = p14.Tip;
    local v16, v17 = RelicCard.Get(p15);

    if not v16 then
        return false;
    end;

    local Body = Tip.Body;
    Body.Top.Title.Text = v16.Name;
    Body.Effect.Text = v17.Effect or v16.Effect;
    Body.Price.Text = "<font family=\"rbxasset://fonts/families/BuilderSans.json\" weight=\"700\" size=\"12\" color=\"#ff8a70\">P R I C E</font>  " .. (v17.Price or v16.Price);
    local v18 = RelicCard.Dread();
    local v19 = 1;

    for i, v in ipairs(v16.Steps) do
        if v.Dread <= v18 then
            v19 = i;
        end;
    end;

    local v20 = v16.Steps[v19];
    RelicCard.Step(Body.Steps.Step1, v20.Dread, v17.Steps and v17.Steps[v19] or v20.Text, v20.Dread <= v18, true);

    return true;
end;

function u1.ShowTip(p21, p22) -- Line: 120
    local Attribute = p22:GetAttribute("Relic");

    if not (Attribute and p21:FillTip(Attribute)) then
        return;
    end;

    p21.TipOwner = p22;
    p21.TipToken = p21.TipToken + 1;
    local Tip = p21.Tip;
    local v23 = p22:FindFirstAncestorWhichIsA("GuiButton") or p22.Parent.Parent;
    local HudScale = p21.Ui.MainUI.UI.Game.Party:FindFirstChild("HudScale");
    local v24 = HudScale and HudScale.Scale or 1;
    Tip.Scale.Scale = v24;
    local AbsolutePosition = Tip.Parent.AbsolutePosition;
    local v25 = v23.AbsolutePosition.Y - AbsolutePosition.Y;
    local AbsoluteSize = Tip.Parent.AbsoluteSize;
    local math_min_ret = math.min(v23.AbsolutePosition.X + v23.AbsoluteSize.X + 12 * v24 - AbsolutePosition.X, AbsoluteSize.X - 340 * v24 - 8);
    local math_max_ret = math.max(8, AbsoluteSize.Y - Tip.AbsoluteSize.Y - 8);
    local math_clamp_ret = math.clamp(v25, 8, math_max_ret);
    Tip.Position = UDim2.fromOffset(math.round(math_min_ret), (math.round(math_clamp_ret)));
    Tip.Visible = true;
end;

function u1.HideTip(u26, u27, p28) -- Line: 141
    local TipToken = u26.TipToken;
    task.delay(p28 or 0, function() -- Line: 143
        -- upvalues: u26 (copy), TipToken (copy), u27 (copy)
        if u26.TipToken == TipToken and u26.TipOwner == u27 then
            u26.Tip.Visible = false;
            u26.TipOwner = nil;
        end;
    end);
end;

function u1.FillRunTab(p29, p30) -- Line: 151
    -- upvalues: LocalPlayer (copy), RelicCard (copy)
    local RelicTitle = p30:FindFirstChild("RelicTitle");
    local Relic = p30:FindFirstChild("Relic");

    if not (RelicTitle and Relic) then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("DreadRelic");
    end;

    local v31, v32 = RelicCard.Get(Character);
    RelicTitle.Visible = v31 ~= nil;
    Relic.Visible = v31 ~= nil;

    if not v31 then
        return;
    end;

    RelicTitle.Count.Visible = true;
    RelicTitle.Count.Amount.Text = "1";
    local v33 = RelicCard.Dread();
    local Card = Relic.Card;
    Card.Emblem.Glyph.Image = v32.Glyph or "";
    local Content = Card.Content;
    Content.Top.RelicName.Text = v31.Name;
    Content.Top.Dread.Value.Text = "DREAD " .. tostring(v33);
    Content.Effect.Text = v32.Effect or v31.Effect;
    Content.Price.Text = "<font family=\"rbxasset://fonts/families/BuilderSans.json\" weight=\"700\" size=\"12\" color=\"#ff8a70\">P R I C E</font>  " .. (v32.Price or v31.Price);

    for i, v in ipairs(v31.Steps) do
        local v34 = Content.Pips:FindFirstChild("Step" .. i);

        if v34 then
            local v35 = v.Dread <= v33;
            v34.ImageColor3 = v35 and RelicCard.Tint.SealLit or RelicCard.Tint.SealDim;
            v34.Num.Text = tostring(v.Dread);
            v34.Num.TextColor3 = v35 and RelicCard.Tint.NumLit or RelicCard.Tint.NumDim;
        end;
    end;
end;

return u1;