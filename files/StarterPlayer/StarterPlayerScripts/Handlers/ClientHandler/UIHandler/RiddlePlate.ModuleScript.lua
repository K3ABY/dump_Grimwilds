-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local u1 = {};
u1.__index = u1;
local u2 = { "I", "II", "III", "IV", "V" };
local Color3_fromRGB_ret = Color3.fromRGB(196, 222, 240);
local Color3_new_ret = Color3.new(0.941176, 0.698039, 0.478431);
local Color3_new_ret2 = Color3.new(0.658824, 0.627451, 0.564706);
local Color3_new_ret3 = Color3.new(0.941176, 0.909804, 0.839216);
local Color3_fromRGB_ret2 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret3 = Color3.fromRGB(168, 226, 150);
local Color3_fromRGB_ret4 = Color3.fromRGB(226, 110, 96);
local Color3_fromRGB_ret5 = Color3.fromRGB(190, 210, 230);
local Color3_fromRGB_ret6 = Color3.fromRGB(115, 110, 100);
local u3 = {
    Right = {
        "CORRECT",
        "Correct",
        Color3_fromRGB_ret3,
        1.6
    },
    Wrong = {
        "WRONG",
        "Wrong",
        Color3_fromRGB_ret4,
        1.6
    },
    Yield = {
        "SHE YIELDS",
        "She Yields",
        Color3_fromRGB_ret,
        2.4
    }
};

function u1.new(p4) -- Line: 33
    -- upvalues: u1 (copy)
    local u5 = setmetatable({}, u1);
    u5.Handler = p4;
    u5.Frame = p4.MainUI.UI.Game:FindFirstChild("RiddlePlate");
    u5.Token = 0;
    u5.Boards = {};

    if u5.Frame then
        u5.Frame.Visible = false;
        u5.Card = u5.Frame:FindFirstChild("Card");
        u5.Strip = u5.Frame:FindFirstChild("Strip");
        u5.HomeZ = u5.Frame.ZIndex;
        local HudScale = u5.Frame:FindFirstChild("HudScale");

        if HudScale then
            HudScale:GetPropertyChangedSignal("Scale"):Connect(function() -- Line: 46
                -- upvalues: u5 (copy)
                if u5.Frame.Visible then
                    u5:Place();
                end;
            end);
        end;

        local GameFolder = game:GetService("ReplicatedStorage"):FindFirstChild("GameFolder");

        if GameFolder then
            GameFolder:GetAttributeChangedSignal("Turn"):Connect(function() -- Line: 54
                -- upvalues: GameFolder (copy), u5 (copy)
                if GameFolder:GetAttribute("Turn") ~= nil then
                    return;
                end;

                task.delay(1.5, function() -- Line: 58
                    -- upvalues: GameFolder (ref), u5 (ref)
                    if GameFolder:GetAttribute("Turn") == nil and (u5.Frame.Visible or #u5.Boards > 0) then
                        u5:Apply({
                            State = "Close"
                        });
                    end;
                end);
            end);
        end;
    end;

    return u5;
end;

function u1.Bounds(p6, p7) -- Line: 69
    local AbsolutePosition = p7.AbsolutePosition;
    local v8 = 0;
    local X = p7.AbsoluteSize.X;
    local Y = p7.AbsoluteSize.Y;
    local Party = p7:FindFirstChild("Party");
    local Foes = p7:FindFirstChild("Foes");
    local Deck = p7:FindFirstChild("Deck");
    local v9;

    if Deck then
        v9 = Deck:FindFirstChild("Vitals");
    else
        v9 = Deck;
    end;

    if Party then
        v8 = Party.AbsolutePosition.X + Party.AbsoluteSize.X - AbsolutePosition.X;
    end;

    if Foes then
        X = Foes.AbsolutePosition.X - AbsolutePosition.X;
    end;

    if v9 and v9.AbsoluteSize.Y > 0 then
        return v8, X, v9.AbsolutePosition.Y - AbsolutePosition.Y;
    end;

    if Deck then
        Y = Deck.AbsolutePosition.Y - AbsolutePosition.Y;
    end;

    return v8, X, Y;
end;

function u1.Place(p10) -- Line: 91
    local Game = p10.Handler.MainUI.UI.Game;
    local TurnOrder = Game:FindFirstChild("TurnOrder");
    local HudScale = p10.Frame:FindFirstChild("HudScale");
    local v11 = HudScale and HudScale.Scale or 1;
    local v12;

    if TurnOrder then
        local HudScale2 = TurnOrder:FindFirstChild("HudScale");
        v12 = TurnOrder.Position.Y.Offset + TurnOrder.Size.Y.Offset * (HudScale2 and HudScale2.Scale or 1);
    else
        v12 = 6;
    end;

    local v13, v14, _ = p10:Bounds(Game);
    local v15 = p10.Strip ~= nil;
    p10.Compact = v15;

    if p10.Card then
        p10.Card.Visible = not v15;
    end;

    if p10.Strip then
        p10.Strip.Visible = v15;
    end;

    if not v15 then
        p10.Frame.ZIndex = p10.HomeZ;
        p10.Frame.Position = UDim2.new(0.5, 0, 0, (math.round(v12 + 12 * v11)));

        return;
    end;

    local math_min_ret = math.min(800, (v14 - v13 - 16 * v11) / v11);
    p10.Strip.Size = UDim2.fromOffset(math.floor(math_min_ret), 0);
    p10.Frame.ZIndex = 21;
    p10.Frame.Position = UDim2.new(0, math.round((v13 + v14) / 2), 0, (math.round(v12 - 3 * v11)));
end;

function u1.SetWells(p16, p17, p18) -- Line: 121
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), Color3_new_ret2 (copy)
    local v19 = {};
    v19[1] = p16.Card and p16.Card.Body.Foot;

    if p16.Strip then
        table.insert(v19, p16.Strip.Body.Tag.Wells);
    end;

    for _, v in v19 do
        local v20 = v;

        for i = 1, 3 do
            local v21 = v20:FindFirstChild("Well" .. i);
            local v22;

            if v21 then
                v21.Visible = i <= p18;
                local v23 = i <= p17;
                local v24 = i == p17 + 1;
                v21.ImageColor3 = v23 and Color3_fromRGB_ret5 or (v24 and Color3_new_ret or Color3_fromRGB_ret6);
                v21.N.TextColor3 = v23 and Color3_fromRGB_ret or (v24 and Color3_new_ret or Color3_new_ret2);
                v22 = i;
            else
                v22 = i;
            end;
        end;
    end;
end;

function u1.PlaceTags(p25) -- Line: 140
    -- upvalues: GuiService (copy)
    local RiddleTags = p25.Handler.MainUI.UI.Game:FindFirstChild("RiddleTags");

    if not RiddleTags or #p25.Boards == 0 then
        return;
    end;

    local HudScale = p25.Frame:FindFirstChild("HudScale");
    local v26 = HudScale and HudScale.Scale or 1;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local GuiInset = GuiService:GetGuiInset();
    local AbsolutePosition = RiddleTags.AbsolutePosition;
    local AbsoluteSize = RiddleTags.AbsoluteSize;
    local Deck = p25.Handler.MainUI.UI.Game:FindFirstChild("Deck");
    local v27 = Deck and Deck.AbsoluteSize.Y > 0 and Deck.AbsolutePosition.Y - AbsolutePosition.Y or AbsoluteSize.Y;
    local v28 = {};

    for _, v in p25.Boards do
        local Head = v.Head;
        local v29 = Head and Head.Parent and workspace_CurrentCamera:WorldToViewportPoint(Head.Position - Vector3.new(0, 2.3, 0));

        if v29 and v29.Z > 0 then
            table.insert(v28, {
                Entry = v,
                X = v29.X - GuiInset.X - AbsolutePosition.X,
                Y = v29.Y - GuiInset.Y - AbsolutePosition.Y
            });
        elseif v.Gui then
            v.Gui.Visible = false;
        end;
    end;

    table.sort(v28, function(p30, p31) -- Line: 163
        return p30.X < p31.X;
    end);
    local v32 = 194 * v26;
    local v33 = 0;

    for i = 2, #v28 do
        local v34 = v28[i - 1].X + v32;
        local v35;

        if v28[i].X < v34 then
            v33 = v33 + (v34 - v28[i].X);
            v28[i].X = v34;
            v35 = i;
        else
            v35 = i;
        end;
    end;

    local v36 = 184 * v26 / 2;
    local v37 = #v28 > 1 and (v33 / #v28 or 0) or 0;

    for _, v in v28 do
        local math_clamp_ret = math.clamp(v.X - v37, v36 + 4, AbsoluteSize.X - v36 - 4);
        local math_min_ret = math.min(v.Y, v27 - 66 * v26 - 6);
        local Gui = v.Entry.Gui;
        Gui.Position = UDim2.fromOffset(math.round(math_clamp_ret), (math.round(math_min_ret)));
        Gui.UIScale.Scale = v26;
        Gui.Visible = true;
    end;
end;

function u1.StopTags(p38) -- Line: 187
    if p38.TagLoop then
        p38.TagLoop:Disconnect();
        p38.TagLoop = nil;
    end;
end;

function u1.ClearAnswers(p39) -- Line: 194
    p39.AnswerToken = (p39.AnswerToken or 0) + 1;
    p39:StopTags();

    for _, v in p39.Boards do
        v.Gui:Destroy();
    end;

    p39.Boards = {};
    p39.Answers = nil;
end;

local function paintChip(p40, p41, p42, p43, p44) -- Line: 204
    if not p40 then
        return;
    end;

    p40.Label.Text = p41;
    p40.Index.Number.Text = p42;
    p40.Border.ImageColor3 = p43;
    p40.Index.Ring.ImageColor3 = p43;
    p40.Label.TextColor3 = p44;
end;

local function findHead(p45) -- Line: 215
    local Character = p45.Character;

    if not Character and p45.Name then
        Character = workspace:FindFirstChild("Enemies");

        if Character then
            Character = Character:WaitForChild(p45.Name, 3);
        end;
    end;

    if Character then
        return Character:FindFirstChild("HumanoidRootPart") or Character:WaitForChild("HumanoidRootPart", 2);
    end;

    return nil;
end;

function u1.PaintRow(p46, p47) -- Line: 227
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_new_ret3 (copy)
    local v48 = p46.Card and p46.Card.Body:FindFirstChild("Answers");

    if not v48 then
        return;
    end;

    v48.Visible = #p47 > 0;

    for i = 1, 3 do
        local v49 = v48:FindFirstChild("Answer" .. i);
        local v50 = p47[i];
        local v51;

        if v49 then
            v49.Visible = v50 ~= nil;

            if v50 then
                local Text = v50.Text;
                local Numeral = v50.Numeral;
                local v52 = Color3_fromRGB_ret2;
                local v53 = Color3_new_ret3;

                if v49 then
                    v49.Label.Text = Text;
                    v49.Index.Number.Text = Numeral;
                    v49.Border.ImageColor3 = v52;
                    v49.Index.Ring.ImageColor3 = v52;
                    v49.Label.TextColor3 = v53;
                    v51 = i;
                else
                    v51 = i;
                end;
            else
                v51 = i;
            end;
        else
            v51 = i;
        end;
    end;
end;

function u1.ShowAnswers(u54, p55) -- Line: 245
    -- upvalues: u2 (copy), findHead (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret3 (copy), RunService (copy)
    u54:ClearAnswers();
    u54.AnswerToken = (u54.AnswerToken or 0) + 1;
    local AnswerToken = u54.AnswerToken;
    local u56 = {};

    for i, v in type(p55) == "table" and p55 and p55 or {} do
        local v57 = {
            Text = v.Text or "",
            Source = v,
            Numeral = u2[i] or tostring(i)
        };
        table.insert(u56, v57);
    end;

    u54.Answers = u56;
    u54:PaintRow(u56);

    if #u56 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 258
        -- upvalues: u56 (copy), findHead (ref), u54 (copy), AnswerToken (copy), u2 (ref), Color3_fromRGB_ret2 (ref), Color3_new_ret3 (ref), RunService (ref)
        for _, v in u56 do
            v.Head = findHead(v.Source);
        end;

        if u54.AnswerToken ~= AnswerToken then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        for i, v in u56 do
            v.X = v.Head and workspace_CurrentCamera:WorldToViewportPoint(v.Head.Position).X or i * 10000;
        end;

        table.sort(u56, function(p58, p59) -- Line: 269
            return p58.X < p59.X;
        end);

        for i, v in u56 do
            v.Numeral = u2[i] or tostring(i);
        end;

        u54:PaintRow(u56);
        local RiddleTagTemplate = game.ReplicatedStorage.Storage.UI:FindFirstChild("RiddleTagTemplate");
        local RiddleTags = u54.Handler.MainUI.UI.Game:FindFirstChild("RiddleTags");

        for i, v in u56 do
            if RiddleTagTemplate and (RiddleTags and v.Head) then
                local v60 = RiddleTagTemplate:Clone();
                v60.Name = "RiddleTag" .. i;
                local Chip = v60.Chip;
                local Text = v.Text;
                local Numeral = v.Numeral;
                local v61 = Color3_fromRGB_ret2;
                local v62 = Color3_new_ret3;

                if Chip then
                    Chip.Label.Text = Text;
                    Chip.Index.Number.Text = Numeral;
                    Chip.Border.ImageColor3 = v61;
                    Chip.Index.Ring.ImageColor3 = v61;
                    Chip.Label.TextColor3 = v62;
                end;

                v60.Parent = RiddleTags;
                v.Gui = v60;
                table.insert(u54.Boards, v);
            end;
        end;

        u54:StopTags();
        u54.TagLoop = RunService.RenderStepped:Connect(function() -- Line: 289
            -- upvalues: u54 (ref)
            u54:PlaceTags();
        end);
        u54:PlaceTags();
    end);
end;

function u1.MarkAnswers(u63, p64, p65) -- Line: 296
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret2 (copy)
    local Answers = u63.Answers;

    if not Answers then
        return;
    end;

    u63.AnswerToken = (u63.AnswerToken or 0) + 1;
    local v66 = u63.Card and u63.Card.Body:FindFirstChild("Answers");

    for i, v in Answers do
        local v67;

        if p64 == nil then
            v67 = false;
        else
            v67 = v.Text == p64;
        end;

        local v68 = v67 and Color3_fromRGB_ret3 or Color3_fromRGB_ret6;
        local v69 = v67 and Color3_fromRGB_ret3 or Color3_new_ret2;

        if v.Gui then
            local Chip = v.Gui.Chip;
            local Text = v.Text;
            local Numeral = v.Numeral;

            if Chip then
                Chip.Label.Text = Text;
                Chip.Index.Number.Text = Numeral;
                Chip.Border.ImageColor3 = v68;
                Chip.Index.Ring.ImageColor3 = v68;
                Chip.Label.TextColor3 = v69;
            end;
        end;

        local v70;

        if v66 then
            v70 = v66:FindFirstChild("Answer" .. i);
        else
            v70 = v66;
        end;

        if v70 then
            local Text = v.Text;
            local Numeral = v.Numeral;

            if v70 then
                v70.Label.Text = Text;
                v70.Index.Number.Text = Numeral;
                v70.Border.ImageColor3 = v68;
                v70.Index.Ring.ImageColor3 = v68;
                v70.Label.TextColor3 = v69;
            end;
        end;
    end;

    local Boards = u63.Boards;
    task.delay(p65 or 1.2, function() -- Line: 316
        -- upvalues: u63 (copy), Boards (copy)
        if u63.Boards == Boards then
            u63:StopTags();
            u63.Boards = {};
        end;

        for _, v in Boards do
            v.Gui:Destroy();
        end;
    end);
end;

function u1.Show(p71) -- Line: 327
    -- upvalues: TweenService (copy)
    p71.Frame.Visible = true;
    local v72 = p71.Compact and p71.Strip or p71.Card;

    if v72 then
        v72 = v72:FindFirstChild("Pop");
    end;

    if v72 then
        v72.Scale = 0.92;
        TweenService:Create(v72, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;
end;

function u1.Hide(u73, p74) -- Line: 337
    u73.Token = u73.Token + 1;
    local Token = u73.Token;
    task.delay(p74 or 0, function() -- Line: 340
        -- upvalues: u73 (copy), Token (copy)
        if u73.Token == Token and u73.Frame then
            u73.Frame.Visible = false;
        end;
    end);
end;

function u1.Apply(p75, p76) -- Line: 347
    -- upvalues: u2 (copy), Color3_new_ret2 (copy), Color3_new_ret3 (copy), u3 (copy)
    if not p75.Frame or type(p76) ~= "table" then
        return;
    end;

    local Body = p75.Card.Body;
    local v77 = p75.Strip and p75.Strip.Body;
    local v78 = p76.Total or 3;
    local v79 = p76.Tier or 1;

    if p76.State == "Close" then
        p75:ClearAnswers();
        p75:Hide(0);

        return;
    end;

    if p76.State ~= "Open" then
        if u3[p76.State] and p75.Frame.Visible then
            local v80 = u3[p76.State];
            Body.Foot.Hint.Text = v80[1];
            Body.Foot.Hint.TextColor3 = v80[3];

            if v77 then
                v77.Tag.Title.Text = v80[2];
                v77.Tag.Title.TextColor3 = v80[3];
            end;

            p75:SetWells(p76.Answered or 0, v78);
            p75:MarkAnswers(p76.Solution, (math.min(v80[4], 1.2)));
            p75:Hide(v80[4]);
        end;

        return;
    end;

    p75.Token = p75.Token + 1;
    Body.Head.Info.Kind.Text = "SILVEREYE  ·  RIDDLE " .. (u2[v79] or tostring(v79)) .. " OF " .. (u2[v78] or tostring(v78));
    Body.Question.Text = p76.Question or "";
    Body.Foot.Hint.Text = "STRIKE HER ANSWER";
    Body.Foot.Hint.TextColor3 = Color3_new_ret2;

    if v77 then
        v77.Question.Text = p76.Question or "";
        v77.Tag.Title.Text = "Riddle";
        v77.Tag.Title.TextColor3 = Color3_new_ret3;
    end;

    p75:SetWells(p76.Answered or 0, v78);
    p75:ShowAnswers(p76.Answers);
    p75:Place();
    p75:Show();
end;

return u1;