-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local InputMode = require(script.Parent.InputMode);
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = nil;
local u6 = false;
local u7 = false;
local u8 = 0;
local u9 = nil;
local u10 = {};
local u11 = {};
local u12 = false;
local u13 = false;
local u14 = 0;
local u15 = false;
local u16 = false;
local u17 = false;
local u18 = {
    Enum.KeyCode.DPadUp,
    Enum.KeyCode.DPadDown,
    Enum.KeyCode.DPadLeft,
    Enum.KeyCode.DPadRight
};
local u19 = {};
local u20 = 0;

local function shown(p21) -- Line: 36
    while p21 and not p21:IsA("LayerCollector") do
        if p21:IsA("GuiObject") and not p21.Visible then
            return false;
        end;

        p21 = p21.Parent;
    end;

    local v22;

    if p21 == nil then
        v22 = false;
    else
        v22 = p21:IsA("LayerCollector") and p21.Enabled and p21:IsDescendantOf(game);
    end;

    return v22;
end;

u1.IsShown = shown;

local function usable(p23) -- Line: 49
    -- upvalues: shown (copy)
    local v24;

    if p23 == nil or p23.Parent == nil then
        v24 = false;
    else
        v24 = p23:IsA("GuiObject") and p23.Selectable and shown(p23);
    end;

    return v24;
end;

local function firstSelectable(p25) -- Line: 53
    -- upvalues: shown (copy)
    local v26 = nil;
    local v27 = nil;
    local v28 = nil;

    for _, descendant in p25:GetDescendants() do
        if descendant:IsA("GuiObject") and (descendant.Selectable and (descendant:GetAttribute("PadSkip") ~= true and shown(descendant))) then
            local AbsolutePosition = descendant.AbsolutePosition;
            local math_floor_ret = math.floor(AbsolutePosition.Y / 8);
            local X = AbsolutePosition.X;

            if not (v26 and (math_floor_ret >= v27 and (math_floor_ret ~= v27 or X >= v28))) then
                v28 = X;
                v27 = math_floor_ret;
                v26 = descendant;
            end;
        end;
    end;

    return v26;
end;

local function resolve(p29, p30) -- Line: 67
    if type(p29) == "function" then
        return p29(p30);
    end;

    if typeof(p29) == "Instance" then
        return p29;
    end;

    if type(p29) == "string" then
        return p30:FindFirstChild(p29, true);
    end;

    return nil;
end;

local function pick(p31) -- Line: 78
    -- upvalues: u2 (copy), u4 (copy), shown (copy), firstSelectable (copy)
    local v32 = u2[p31] or {};
    local v33 = u4[p31];

    if v32.Remember ~= false then
        local v34;

        if v33 == nil or v33.Parent == nil then
            v34 = false;
        else
            v34 = v33:IsA("GuiObject") and v33.Selectable and shown(v33);
        end;

        if v34 and v33:IsDescendantOf(p31) then
            return v33;
        end;
    end;

    local Default = v32.Default;

    if type(Default) == "function" then
        Default = Default(p31);
    elseif typeof(Default) ~= "Instance" then
        if type(Default) == "string" then
            Default = p31:FindFirstChild(Default, true);
        else
            Default = nil;
        end;
    end;

    local v35;

    if Default == nil or Default.Parent == nil then
        v35 = false;
    else
        v35 = Default:IsA("GuiObject") and Default.Selectable and shown(Default);
    end;

    if v35 then
        return Default;
    end;

    return firstSelectable(p31);
end;

local function top() -- Line: 91
    -- upvalues: u3 (copy)
    return u3[#u3];
end;

local function topOpts() -- Line: 95
    -- upvalues: u3 (copy), u2 (copy)
    local v36 = u3[#u3];

    return v36 and u2[v36] or nil;
end;

local function select(p37) -- Line: 100
    -- upvalues: GuiService (copy)
    if GuiService.SelectedObject ~= p37 then
        GuiService.SelectedObject = p37;
    end;
end;

local function walking() -- Line: 106
    -- upvalues: Players (copy)
    local v38 = Players.LocalPlayer and Players.LocalPlayer.Character;
    local v39;

    if v38 then
        v39 = v38:FindFirstChildOfClass("Humanoid");
    else
        v39 = v38;
    end;

    if v38 then
        v38 = v38:FindFirstChild("HumanoidRootPart");
    end;

    local v40;

    if v39 == nil or (v38 == nil or (v39.Health <= 0 or v39.WalkSpeed <= 0)) then
        v40 = false;
    else
        v40 = not v38.Anchored;
    end;

    return v40;
end;

local function walkScreen(p41) -- Line: 113
    if not p41 then
        return false;
    end;

    if p41.Walk ~= nil then
        return p41.Walk == true;
    end;

    local v42;

    if (p41.Layer or 0) == 0 then
        v42 = not p41.Back and not p41.OnDemand;
    else
        v42 = false;
    end;

    return v42;
end;

local function waiting() -- Line: 123
    -- upvalues: u15 (ref), u3 (copy), u2 (copy), walking (copy)
    local v43 = not u15;

    if v43 then
        local v44 = u3[#u3];
        local v45 = v44 and u2[v44] or nil;

        if v45 then
            if v45.Walk == nil then
                if (v45.Layer or 0) == 0 then
                    v43 = not v45.Back and not v45.OnDemand;
                else
                    v43 = false;
                end;
            else
                v43 = v45.Walk == true;
            end;
        else
            v43 = false;
        end;

        if v43 then
            v43 = walking();
        end;
    end;

    return v43;
end;

u1.Walking = walking;

function u1.Focus() -- Line: 129
    -- upvalues: u1 (copy), InputMode (copy), walking (copy), u16 (ref), u15 (ref), u3 (copy), GuiService (copy), shown (copy), u2 (copy), pick (copy)
    if u1.Suspend then
        return;
    end;

    if not InputMode.IsGamepad() then
        return;
    end;

    local v46 = walking();

    if v46 and not u16 then
        u15 = false;
    end;

    u16 = v46;
    local v47 = u3[#u3];

    if not v47 then
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject then
            local v48;

            if SelectedObject == nil or SelectedObject.Parent == nil then
                v48 = false;
            else
                v48 = SelectedObject:IsA("GuiObject") and SelectedObject.Selectable and shown(SelectedObject);
            end;

            if not v48 and GuiService.SelectedObject ~= nil then
                GuiService.SelectedObject = nil;
            end;
        end;

        return;
    end;

    local v49 = not u15;

    if v49 then
        local v50 = u3[#u3];
        local v51 = v50 and u2[v50] or nil;

        if v51 then
            if v51.Walk == nil then
                if (v51.Layer or 0) == 0 then
                    v49 = not v51.Back and not v51.OnDemand;
                else
                    v49 = false;
                end;
            else
                v49 = v51.Walk == true;
            end;
        else
            v49 = false;
        end;

        if v49 then
            v49 = walking();
        end;
    end;

    if v49 then
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and (SelectedObject:IsDescendantOf(v47) and GuiService.SelectedObject ~= nil) then
            GuiService.SelectedObject = nil;
        end;

        return;
    end;

    local SelectedObject = GuiService.SelectedObject;
    local v52;

    if SelectedObject == nil or SelectedObject.Parent == nil then
        v52 = false;
    else
        v52 = SelectedObject:IsA("GuiObject") and SelectedObject.Selectable and shown(SelectedObject);
    end;

    if v52 and SelectedObject:IsDescendantOf(v47) then
        return;
    end;

    local v53 = pick(v47);

    if GuiService.SelectedObject ~= v53 then
        GuiService.SelectedObject = v53;
    end;
end;

local function handle(p54, p55, p56) -- Line: 163
    -- upvalues: InputMode (copy), u3 (copy), u2 (copy), u1 (copy), u15 (ref), walking (copy), GuiService (copy), u5 (ref), u4 (copy), shown (copy), pick (copy)
    if p55 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    end;

    if not InputMode.IsGamepad() then
        return Enum.ContextActionResult.Pass;
    end;

    local u57 = u3[#u3];
    local v58 = u3[#u3];
    local u59 = v58 and u2[v58] or nil;

    if p54 == "PadNavHud" then
        if u1.View() then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    if not (u57 and u59) then
        return Enum.ContextActionResult.Pass;
    end;

    local KeyCode = p56.KeyCode;

    if p54 == "PadNavGrab" then
        local v60 = not u15;

        if v60 then
            local v61 = u3[#u3];
            local v62 = v61 and u2[v61] or nil;

            if v62 then
                if v62.Walk == nil then
                    if (v62.Layer or 0) == 0 then
                        v60 = not v62.Back and not v62.OnDemand;
                    else
                        v60 = false;
                    end;
                else
                    v60 = v62.Walk == true;
                end;
            else
                v60 = false;
            end;

            if v60 then
                v60 = walking();
            end;
        end;

        if not v60 then
            return Enum.ContextActionResult.Pass;
        end;

        u15 = true;
        u1.Focus();

        return Enum.ContextActionResult.Sink;
    end;

    local v63 = not u15;

    if v63 then
        local v64 = u3[#u3];
        local v65 = v64 and u2[v64] or nil;

        if v65 then
            if v65.Walk == nil then
                if (v65.Layer or 0) == 0 then
                    v63 = not v65.Back and not v65.OnDemand;
                else
                    v63 = false;
                end;
            else
                v63 = v65.Walk == true;
            end;
        else
            v63 = false;
        end;

        if v63 then
            v63 = walking();
        end;
    end;

    if v63 then
        return Enum.ContextActionResult.Pass;
    end;

    if KeyCode == Enum.KeyCode.ButtonB and u15 then
        local v66;

        if u59 then
            if u59.Walk == nil then
                if (u59.Layer or 0) == 0 then
                    v66 = not u59.Back and not u59.OnDemand;
                else
                    v66 = false;
                end;
            else
                v66 = u59.Walk == true;
            end;
        else
            v66 = false;
        end;

        if v66 and walking() then
            if u59.Back then
                u59.Back(u57);
            end;

            u15 = false;

            if GuiService.SelectedObject ~= nil then
                GuiService.SelectedObject = nil;
            end;

            return Enum.ContextActionResult.Sink;
        end;
    end;

    local v67 = u59.Buttons and u59.Buttons[KeyCode];

    if v67 then
        if v67(u57, GuiService.SelectedObject) == false then
            return Enum.ContextActionResult.Pass;
        end;

        u1.Focus();

        return Enum.ContextActionResult.Sink;
    end;

    if KeyCode == Enum.KeyCode.ButtonB then
        if u59.Back then
            if u59.Back(u57) == false then
                return Enum.ContextActionResult.Pass;
            end;

            task.defer(u1.Focus);

            return Enum.ContextActionResult.Sink;
        end;

        if u57 ~= u5 then
            return Enum.ContextActionResult.Pass;
        end;

        u1.Close(u5);

        return Enum.ContextActionResult.Sink;
    end;

    if not ((KeyCode == Enum.KeyCode.ButtonL1 or KeyCode == Enum.KeyCode.ButtonR1) and u59.Tabs) then
        return Enum.ContextActionResult.Pass;
    end;

    if u59.Tabs(KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1, u57) == false then
        return Enum.ContextActionResult.Pass;
    end;

    task.defer(function() -- Line: 230
        -- upvalues: u59 (copy), u4 (ref), u57 (copy), GuiService (ref), shown (ref), pick (ref)
        if u59.ResetOnTab ~= false then
            u4[u57] = nil;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v68;

        if SelectedObject == nil or SelectedObject.Parent == nil then
            v68 = false;
        else
            v68 = SelectedObject:IsA("GuiObject") and SelectedObject.Selectable and shown(SelectedObject);
        end;

        if not (v68 and SelectedObject:IsDescendantOf(u57)) then
            local v69 = pick(u57);

            if GuiService.SelectedObject ~= v69 then
                GuiService.SelectedObject = v69;
            end;
        end;
    end);

    return Enum.ContextActionResult.Sink;
end;

local u70 = {
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.ButtonR1,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY
};

local function rebind() -- Line: 247
    -- upvalues: InputMode (copy), u3 (copy), u6 (ref), ContextActionService (copy), handle (copy), u70 (copy), u17 (ref), u18 (copy), u15 (ref)
    local v71 = InputMode.IsGamepad() and #u3 > 0;

    if v71 and not u6 then
        u6 = true;
        ContextActionService:BindActionAtPriority("PadNavScreen", handle, false, 3000, table.unpack(u70));
    elseif not v71 and u6 then
        u6 = false;
        ContextActionService:UnbindAction("PadNavScreen");
    end;

    if v71 and not u17 then
        u17 = true;
        ContextActionService:BindActionAtPriority("PadNavGrab", handle, false, 2999, table.unpack(u18));
    elseif not v71 and u17 then
        u17 = false;
        ContextActionService:UnbindAction("PadNavGrab");
    end;

    if #u3 == 0 then
        u15 = false;
    end;
end;

local function push(p72) -- Line: 268
    -- upvalues: u3 (copy), u2 (copy), rebind (copy), u1 (copy)
    local table_find_ret = table.find(u3, p72);

    if table_find_ret then
        table.remove(u3, table_find_ret);
    end;

    local v73 = u2[p72] and (u2[p72].Layer or 0) or 0;
    local v74 = #u3 + 1;

    for i = #u3, 1, -1 do
        local v75 = u2[u3[i]];
        local v76;

        if v73 < (v75 and v75.Layer or 0) then
            v74 = i;
            v76 = v74;
            local v77 = v74;
            v74 = v76;
            v77 = v76;
        else
            v76 = i;
        end;
    end;

    table.insert(u3, v74, p72);
    local v78 = u2[p72];

    if v78 and v78.Trap ~= false then
        p72.SelectionGroup = true;
        p72.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
        p72.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
        p72.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
        p72.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    end;

    rebind();

    if v78 and v78.OnOpen then
        task.spawn(v78.OnOpen, p72);
    end;

    task.defer(u1.Focus);
end;

local function pop(p79) -- Line: 297
    -- upvalues: u3 (copy), GuiService (copy), u2 (copy), u4 (copy), rebind (copy), u1 (copy)
    local table_find_ret = table.find(u3, p79);

    if not table_find_ret then
        return;
    end;

    table.remove(u3, table_find_ret);
    local SelectedObject = GuiService.SelectedObject;

    if SelectedObject and (SelectedObject:IsDescendantOf(p79) and GuiService.SelectedObject ~= nil) then
        GuiService.SelectedObject = nil;
    end;

    local v80 = u2[p79];

    if v80 and v80.Remember == false then
        u4[p79] = nil;
    end;

    rebind();

    if v80 and v80.OnClose then
        task.spawn(v80.OnClose, p79);
    end;

    task.defer(u1.Focus);
end;

local function scrollbarPart(p81) -- Line: 318
    if not p81:IsA("GuiButton") then
        return false;
    end;

    if p81.Name == "Thumb" then
        return true;
    end;

    local v82;

    if p81.Name:sub(-5) == "Track" then
        v82 = p81:FindFirstChild("Thumb") ~= nil;
    else
        v82 = false;
    end;

    return v82;
end;

local function skipScrollbars(p83) -- Line: 328
    for _, descendant in p83:GetDescendants() do
        local v84;

        if descendant:IsA("GuiButton") then
            if descendant.Name == "Thumb" then
                v84 = true;
            elseif descendant.Name:sub(-5) == "Track" then
                v84 = descendant:FindFirstChild("Thumb") ~= nil;
            else
                v84 = false;
            end;
        else
            v84 = false;
        end;

        if v84 then
            descendant.Selectable = false;
        end;
    end;

    p83.DescendantAdded:Connect(function(p85) -- Line: 334
        local v86;

        if p85:IsA("GuiButton") then
            if p85.Name == "Thumb" then
                v86 = true;
            elseif p85.Name:sub(-5) == "Track" then
                v86 = p85:FindFirstChild("Thumb") ~= nil;
            else
                v86 = false;
            end;
        else
            v86 = false;
        end;

        if v86 then
            p85.Selectable = false;
        end;
    end);
end;

function u1.Watch(u87, p88) -- Line: 341
    -- upvalues: u2 (copy), skipScrollbars (copy), pop (copy), u4 (copy), u1 (copy)
    local v89 = p88 or {};

    if not u2[u87] then
        skipScrollbars(u87);
    end;

    u2[u87] = v89;
    v89.Shown = false;
    u87.Destroying:Connect(function() -- Line: 348
        -- upvalues: pop (ref), u87 (copy), u2 (ref), u4 (ref)
        pop(u87);
        u2[u87] = nil;
        u4[u87] = nil;
    end);
    u1.Start();

    return u87;
end;

function u1.Hud(p90, p91) -- Line: 357
    -- upvalues: u5 (ref), u1 (copy)
    local v92 = p91 or {};
    v92.OnDemand = true;
    u5 = p90;

    return u1.Watch(p90, v92);
end;

function u1.Open(p93) -- Line: 364
    -- upvalues: u2 (copy), u1 (copy), u15 (ref), push (copy)
    if not u2[p93] then
        u1.Watch(p93, {
            OnDemand = true
        });
    end;

    u15 = true;
    push(p93);
end;

function u1.Close(p94) -- Line: 372
    -- upvalues: u2 (copy), pop (copy)
    local v95 = u2[p94];

    if v95 then
        v95.Resume = nil;
    end;

    pop(p94);
end;

function u1.Top() -- Line: 380
    -- upvalues: u3 (copy)
    return u3[#u3];
end;

function u1.IsOpen(p96) -- Line: 384
    -- upvalues: u3 (copy)
    return table.find(u3, p96) ~= nil;
end;

function u1.Covered() -- Line: 388
    -- upvalues: u3 (copy), u2 (copy)
    for _, v in u3 do
        local v97 = u2[v];
        local v98;

        if v97 then
            if v97.Walk == nil then
                if (v97.Layer or 0) == 0 then
                    v98 = not v97.Back and not v97.OnDemand;
                else
                    v98 = false;
                end;
            else
                v98 = v97.Walk == true;
            end;
        else
            v98 = false;
        end;

        if not v98 then
            return true;
        end;
    end;

    return false;
end;

function u1.Select(p99) -- Line: 397
    -- upvalues: InputMode (copy), shown (copy), u15 (ref), GuiService (copy)
    if InputMode.IsGamepad() then
        local v100;

        if p99 == nil or p99.Parent == nil then
            v100 = false;
        else
            v100 = p99:IsA("GuiObject") and p99.Selectable and shown(p99);
        end;

        if v100 then
            u15 = true;

            if GuiService.SelectedObject ~= p99 then
                GuiService.SelectedObject = p99;
            end;
        end;
    end;
end;

function u1.Engaged() -- Line: 404
    -- upvalues: u15 (ref)
    return u15;
end;

function u1.Release() -- Line: 408
    -- upvalues: u15 (ref), u1 (copy)
    u15 = false;
    u1.Focus();
end;

function u1.Remember(p101, p102) -- Line: 413
    -- upvalues: u4 (copy)
    u4[p101] = p102;
end;

function u1.SetHighlight(p103) -- Line: 417
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:WaitForChild("PlayerGui");
    end;

    if LocalPlayer then
        LocalPlayer.SelectionImageObject = p103;
    end;
end;

local function sliderStep(p104) -- Line: 425
    -- upvalues: GuiService (copy), u11 (copy)
    local SelectedObject = GuiService.SelectedObject;

    if SelectedObject then
        SelectedObject = u11[SelectedObject];
    end;

    if not SelectedObject then
        return false;
    end;

    SelectedObject(p104);

    return true;
end;

local function sliderAction(p105, p106, p107) -- Line: 435
    -- upvalues: InputMode (copy), GuiService (copy), u11 (copy), u13 (ref), u14 (ref)
    if not InputMode.IsGamepad() then
        return Enum.ContextActionResult.Pass;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if not (SelectedObject and u11[SelectedObject]) then
        return Enum.ContextActionResult.Pass;
    end;

    if p107.KeyCode == Enum.KeyCode.Thumbstick1 then
        local X = p107.Position.X;

        if math.abs(X) > 0.6 and not u13 then
            u13 = true;
            local v108 = X > 0 and 1 or -1;
            local SelectedObject2 = GuiService.SelectedObject;

            if SelectedObject2 then
                SelectedObject2 = u11[SelectedObject2];
            end;

            if SelectedObject2 then
                SelectedObject2(v108);
            end;
        elseif math.abs(X) < 0.3 then
            u13 = false;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    if p106 ~= Enum.UserInputState.Begin then
        if p106 ~= Enum.UserInputState.End and p106 ~= Enum.UserInputState.Cancel then
            return Enum.ContextActionResult.Pass;
        end;

        u14 = u14 + 1;

        return Enum.ContextActionResult.Sink;
    end;

    local u109 = p107.KeyCode == Enum.KeyCode.DPadRight and 1 or -1;
    local SelectedObject2 = GuiService.SelectedObject;

    if SelectedObject2 then
        SelectedObject2 = u11[SelectedObject2];
    end;

    if SelectedObject2 then
        SelectedObject2(u109);
    end;

    u14 = u14 + 1;
    local u110 = u14;
    task.delay(0.35, function() -- Line: 458
        -- upvalues: u14 (ref), u110 (copy), u109 (copy), GuiService (ref), u11 (ref)
        while u14 == u110 do
            local v111 = u109;
            local SelectedObject3 = GuiService.SelectedObject;

            if SelectedObject3 then
                SelectedObject3 = u11[SelectedObject3];
            end;

            local v112;

            if SelectedObject3 then
                SelectedObject3(v111);
                v112 = true;
            else
                v112 = false;
            end;

            if not v112 then
                break;
            end;

            task.wait(0.09);
        end;
    end);

    return Enum.ContextActionResult.Sink;
end;

function u1.Slider(u113, p114) -- Line: 471
    -- upvalues: u11 (copy), u12 (ref), ContextActionService (copy), sliderAction (copy)
    u11[u113] = p114;
    u113.Selectable = true;
    u113.NextSelectionLeft = u113;
    u113.NextSelectionRight = u113;
    u113.Destroying:Connect(function() -- Line: 476
        -- upvalues: u11 (ref), u113 (copy)
        u11[u113] = nil;
    end);

    if not u12 then
        u12 = true;
        ContextActionService:BindActionAtPriority("PadNavSlider", sliderAction, false, 3001, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight, Enum.KeyCode.Thumbstick1);
    end;
end;

function u1.UseHighlight(p115) -- Line: 485
    -- upvalues: Players (copy), u9 (ref), u10 (ref), u1 (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:WaitForChild("PlayerGui");
    end;

    if not LocalPlayer then
        return nil;
    end;

    local PadHighlight = LocalPlayer:FindFirstChild("PadHighlight");

    if PadHighlight then
        PadHighlight:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PadHighlight";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = false;
    ScreenGui.DisplayOrder = 2000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u9 = p115:Clone();
    u9.Visible = false;
    u9.AnchorPoint = Vector2.zero;
    u9.Parent = ScreenGui;
    u10 = {};

    for _, child in u9:GetChildren() do
        if child:IsA("GuiObject") then
            u10[child] = child.Position;
        end;
    end;

    ScreenGui.Parent = LocalPlayer;
    local Frame = Instance.new("Frame");
    Frame.Name = "PadBlank";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(0, 0);
    u1.SetHighlight(Frame);

    return u9;
end;

local function breathe() -- Line: 520
    -- upvalues: u9 (ref), GuiService (copy), InputMode (copy), shown (copy), u10 (ref)
    if not u9 then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if InputMode.IsGamepad() and SelectedObject then
        local v116;

        if SelectedObject == nil or SelectedObject.Parent == nil then
            v116 = false;
        else
            v116 = SelectedObject:IsA("GuiObject") and SelectedObject.Selectable and shown(SelectedObject);
        end;

        if v116 then
            local Attribute = SelectedObject:GetAttribute("PadFocus");

            if type(Attribute) == "string" then
                SelectedObject = SelectedObject:FindFirstChild(Attribute, true) or SelectedObject;
            end;

            local AbsolutePosition = SelectedObject.AbsolutePosition;
            local AbsoluteSize = SelectedObject.AbsoluteSize;
            local math_max_ret = math.max(AbsoluteSize.X, 28);
            local math_max_ret2 = math.max(AbsoluteSize.Y, 28);
            local v117 = AbsolutePosition.Y - (math_max_ret2 - AbsoluteSize.Y) / 2;
            u9.Position = UDim2.fromOffset(math.round(AbsolutePosition.X - (math_max_ret - AbsoluteSize.X) / 2), (math.round(v117)));
            u9.Size = UDim2.fromOffset(math.round(math_max_ret), (math.round(math_max_ret2)));
            u9.Visible = true;
            local v118 = os.clock() * 3.2;
            local v119 = math.sin(v118) > 0 and 2 or 0;

            for i, v in u10 do
                i.Position = v + UDim2.fromOffset((v.X.Scale > 0.5 and 1 or -1) * v119, (v.Y.Scale > 0.5 and 1 or -1) * v119);
            end;

            return;
        end;
    end;

    u9.Visible = false;
end;

local function sweep() -- Line: 547
    -- upvalues: u2 (copy), shown (copy), push (copy), u3 (copy), pop (copy), u1 (copy)
    for i, v in u2 do
        local v120 = shown(i);

        if v120 ~= v.Shown then
            v.Shown = v120;

            if v120 then
                if not v.OnDemand or v.Resume then
                    v.Resume = nil;
                    push(i);
                end;
            else
                if v.OnDemand and table.find(u3, i) then
                    v.Resume = true;
                end;

                pop(i);
            end;
        end;
    end;

    u1.Focus();
end;

function u1.View() -- Line: 568
    -- upvalues: InputMode (copy), u20 (ref), u3 (copy), u5 (ref), u1 (copy), shown (copy), u19 (copy)
    if not InputMode.IsGamepad() then
        return false;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u20 < 0.35 then
        return true;
    end;

    local v121 = u3[#u3];

    if v121 and v121 == u5 then
        u20 = os_clock_ret;
        u1.Close(u5);

        return true;
    end;

    if v121 or not (u5 and shown(u5)) then
        for _, v in u19 do
            if v() then
                u20 = os_clock_ret;

                return true;
            end;
        end;

        return false;
    end;

    u20 = os_clock_ret;
    u1.Open(u5);

    return true;
end;

function u1.OnView(p122) -- Line: 595
    -- upvalues: u19 (copy)
    table.insert(u19, p122);
end;

function u1.Start() -- Line: 599
    -- upvalues: u7 (ref), GuiService (copy), ContextActionService (copy), handle (copy), InputMode (copy), u1 (copy), u3 (copy), u4 (copy), rebind (copy), RunService (copy), breathe (copy), u8 (ref), sweep (copy)
    if u7 then
        return;
    end;

    u7 = true;
    GuiService.AutoSelectGuiEnabled = false;
    ContextActionService:BindActionAtPriority("PadNavHud", handle, false, 3000, Enum.KeyCode.ButtonSelect);
    local success, result = pcall(function() -- Line: 606
        return game:GetService("GamepadService");
    end);

    if success and result then
        result:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() -- Line: 610
            -- upvalues: result (copy), InputMode (ref), u1 (ref)
            if result.GamepadCursorEnabled and InputMode.IsGamepad() then
                pcall(function() -- Line: 612
                    -- upvalues: result (ref)
                    result:DisableGamepadCursor();
                end);
                u1.View();
            end;
        end);
    end;

    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 619
        -- upvalues: GuiService (ref), u3 (ref), u4 (ref)
        local SelectedObject = GuiService.SelectedObject;
        local v123 = u3[#u3];

        if SelectedObject and (v123 and SelectedObject:IsDescendantOf(v123)) then
            u4[v123] = SelectedObject;
        end;
    end);
    InputMode.OnChanged(function(p124) -- Line: 626
        -- upvalues: rebind (ref), u1 (ref), GuiService (ref)
        rebind();

        if p124 == "Gamepad" then
            u1.Focus();

            return;
        end;

        if GuiService.SelectedObject ~= nil then
            GuiService.SelectedObject = nil;
        end;
    end);
    RunService.RenderStepped:Connect(breathe);
    RunService.Heartbeat:Connect(function() -- Line: 635
        -- upvalues: u8 (ref), sweep (ref)
        local os_clock_ret = os.clock();

        if os_clock_ret - u8 < 0.12 then
            return;
        end;

        u8 = os_clock_ret;
        sweep();
    end);
end;

return u1;