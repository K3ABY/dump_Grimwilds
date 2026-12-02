-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    MinZoom = 0.5,
    DefaultMinZoom = game:GetService("StarterPlayer").CameraMinZoomDistance,
    PopZoom = 10,
    Allowed = false,
    WasFirst = false
};
local u2 = {};

function u1.InFirstPerson() -- Line: 21
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
        return (workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 1;
    end;

    return false;
end;

function u1.ByChoice() -- Line: 29
    -- upvalues: LocalPlayer (copy), u1 (copy)
    local v3;

    if LocalPlayer.CameraMode == Enum.CameraMode.Classic then
        v3 = u1.InFirstPerson();
    else
        v3 = false;
    end;

    return v3;
end;

function u1.ShowCharacter() -- Line: 33
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    for _, descendant in Character:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;
end;

local function freeMouse() -- Line: 43
    -- upvalues: UserInputService (copy)
    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    end;
end;

function u1.Allow(p4) -- Line: 49
    -- upvalues: u1 (copy), LocalPlayer (copy), UserInputService (copy)
    local v5 = p4 == true;
    u1.Allowed = v5;

    if v5 then
        LocalPlayer.CameraMinZoomDistance = u1.MinZoom;

        return;
    end;

    local v6 = u1.ByChoice() or u1.WasFirst;
    u1.WasFirst = false;
    LocalPlayer.CameraMinZoomDistance = u1.DefaultMinZoom;

    if v6 then
        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end;

        u1.ShowCharacter();
    end;
end;

function u1.PopOut() -- Line: 67
    -- upvalues: u1 (copy), LocalPlayer (copy), UserInputService (copy)
    if not (u1.Allowed and u1.ByChoice()) then
        return;
    end;

    local math_max_ret = math.max(u1.PopZoom, u1.DefaultMinZoom);
    local math_min_ret = math.min(math_max_ret, LocalPlayer.CameraMaxZoomDistance);
    LocalPlayer.CameraMinZoomDistance = math_min_ret;

    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    end;

    task.defer(function() -- Line: 72
        -- upvalues: u1 (ref), LocalPlayer (ref), math_min_ret (copy)
        if u1.Allowed and LocalPlayer.CameraMinZoomDistance == math_min_ret then
            LocalPlayer.CameraMinZoomDistance = u1.MinZoom;
        end;
    end);
end;

function u1.WrapMenus(p7, p8, p9) -- Line: 81
    -- upvalues: u2 (copy), u1 (copy)
    local v10 = p9 or 0;

    if type(p7) ~= "table" or v10 > 2 then
        return;
    end;

    local v11 = {};

    for i, v in pairs(p7) do
        if type(i) == "string" and (type(v) == "function" and (i:match("^Open") and not i:match("^Opened"))) then
            table.insert(v11, i);
        end;
    end;

    for _, v in p8 or {} do
        local v12 = rawget(p7, v);

        if type(v12) == "function" then
            table.insert(v11, v);
        end;
    end;

    for _, v in v11 do
        local u13 = rawget(p7, v);

        if type(u13) == "function" and not u2[u13] then
            local function opener(...) -- Line: 98
                -- upvalues: u1 (ref), u13 (copy)
                u1.PopOut();

                return u13(...);
            end;

            u2[opener] = true;
            p7[v] = opener;
        end;
    end;

    local v14 = getmetatable(p7);

    if type(v14) == "table" then
        local v15 = rawget(v14, "__index");

        if type(v15) == "table" and v14.__index ~= p7 then
            u1.WrapMenus(v14.__index, p8, v10 + 1);
        end;
    end;
end;

function u1.Watch() -- Line: 115
    -- upvalues: u1 (copy), RunService (copy), UserInputService (copy)
    if u1.Watching then
        return;
    end;

    u1.Watching = true;
    RunService:BindToRenderStep("FreeLookTrack", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 118
        -- upvalues: u1 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
            local v16 = u1.Allowed and u1.ByChoice();
            u1.WasFirst = v16;
        end;
    end);
    local u17 = nil;

    local function hook() -- Line: 125
        -- upvalues: u17 (ref), u1 (ref), UserInputService (ref)
        if u17 then
            u17:Disconnect();
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return;
        end;

        u17 = workspace_CurrentCamera:GetPropertyChangedSignal("CameraType"):Connect(function() -- Line: 129
            -- upvalues: workspace_CurrentCamera (copy), u1 (ref), UserInputService (ref)
            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable and u1.WasFirst then
                u1.WasFirst = false;

                if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                end;

                u1.ShowCharacter();
            end;
        end);
    end;

    hook();
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hook);
end;

return u1;