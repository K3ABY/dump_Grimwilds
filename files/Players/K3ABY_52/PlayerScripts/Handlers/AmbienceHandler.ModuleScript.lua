-- Decompiled with Potassium's decompiler.

game:GetService("StarterGui");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("Lighting");
game:GetService("Teams");
local SoundService = game:GetService("SoundService");
local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local Signal = require(ReplicatedStorage.Classes.Signal);
require(ReplicatedStorage.Classes.TableUtils);
require(ReplicatedStorage.Classes.ValueUtils);
require(ReplicatedStorage.Classes.FunctionUtils);
local Ambience = require(ReplicatedStorage.Data.Ambience);
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 20
    -- upvalues: u1 (copy), Signal (copy), Ambience (copy)
    local u2 = setmetatable({}, u1);
    u2.Name = "AmbienceHandler";
    u2.Connects = {};
    u2.Debounce = {};
    u2.Music = {};
    u2.ActiveMusic = {};
    u2.MusicTweens = {};
    u2.SoundEffects = {};
    u2.ActiveEffects = {};
    u2.PreviousZone = nil;
    u2.CurrentZone = nil;
    u2.MusicState = nil;
    u2.MuteMusic = nil;
    u2.OnMuteMusic = Signal.new();
    u2.OnZoneChange = Signal.new();
    u2.OnInitialize = Signal.new();
    u2.Connects.OnInitialize = u2.OnInitialize:Connect(function() -- Line: 44
        -- upvalues: u2 (copy), Ambience (ref)
        u2.MuteMusic = false;
        u2.Connects.UpdateAmbience = u2.OnZoneChange:Connect(function(p3, p4) -- Line: 48
            -- upvalues: u2 (ref), Ambience (ref)
            if p3 == "Music" then
                if u2.CurrentZone ~= p4 or Ambience.Music[p4] then
                    u2.PreviousZone = u2.CurrentZone;
                    u2.CurrentZone = p4;
                    u2:UpdateAmbient();
                end;
            elseif p3 == "Lighting" then
                u2.PreviousLightingState = u2.CurrentLightingState;
                u2.CurrentLightingState = p4;
            end;
        end);
    end);
    u2.Connects.MuteMusic = u2.OnMuteMusic:Connect(function(p5) -- Line: 63
        -- upvalues: u2 (copy)
        u2.MuteMusic = p5;
        u2:UpdateAmbient();
    end);

    return u2;
end;

function u1.PlaySound(p6, p7, p8, p9) -- Line: 71
    -- upvalues: Ambience (copy), SoundService (copy)
    local v10 = nil;

    if p6.SoundEffects[p7] then
        v10 = p6.SoundEffects[p7];
    elseif Ambience.Sounds[p7] then
        p6.SoundEffects[p7] = Instance.new("Sound");
        p6.SoundEffects[p7].SoundGroup = SoundService:FindFirstChild("Effects");

        for i, _ in pairs(Ambience.Sounds[p7]) do
            p6.SoundEffects[p7][i] = Ambience.Sounds[p7][i];
        end;

        v10 = p6.SoundEffects[p7];
    end;

    if v10 then
        if p9 then
            for i, v in pairs(p9) do
                p6.SoundEffects[p7][i] = v;
            end;
        end;

        if p8 then
            SoundService:PlayLocalSound(v10);

            return;
        end;

        v10.Parent = workspace.Audio;
        v10:Play();
        p6.ActiveEffects[p7] = true;
    end;
end;

function u1.StopSound(p11, p12, p13) -- Line: 105
    -- upvalues: Ambience (copy)
    local v14 = nil;

    if p11.SoundEffects[p12] then
        v14 = p11.SoundEffects[p12];
    elseif Ambience.Sounds[p12] then
        p11.SoundEffects[p12] = Instance.new("Sound");

        for i, _ in pairs(Ambience.Sounds[p12]) do
            p11.SoundEffects[p12][i] = Ambience.Sounds[p12][i];
        end;

        v14 = p11.SoundEffects[p12];
    end;

    if v14 then
        v14:Stop();
        v14.Parent = nil;

        for i, _ in pairs(Ambience.Sounds[p12]) do
            p11.SoundEffects[p12][i] = Ambience.Sounds[p12][i];
        end;

        if not p13 then
            p11.ActiveEffects[p12] = nil;
        end;
    end;
end;

function u1.GetMusicSound(p15, p16) -- Line: 134
    -- upvalues: Ambience (copy), SoundService (copy)
    if p15.Music[p16] then
        return p15.Music[p16];
    end;

    local v17;

    if p16 then
        v17 = Ambience.Music[p16];
    else
        v17 = p16;
    end;

    if not (v17 and v17.Sound) then
        return nil;
    end;

    local Sound = Instance.new("Sound");

    for i, v in pairs(v17.Sound) do
        Sound[i] = v;
    end;

    Sound.Name = p16;
    Sound.Looped = not v17.Once;
    Sound.SoundGroup = SoundService:FindFirstChild("Music");
    p15.Music[p16] = Sound;

    return Sound;
end;

function u1.FadeMusic(u18, u19, p20, u21) -- Line: 153
    -- upvalues: TweenService (copy)
    local v22 = u18.Music[u19];

    if not v22 then
        return nil;
    end;

    if u18.MusicTweens[u19] then
        u18.MusicTweens[u19]:Cancel();
    end;

    local u23 = TweenService:Create(v22, TweenInfo.new(2), {
        Volume = p20
    });
    u18.MusicTweens[u19] = u23;
    u23.Completed:Connect(function(p24) -- Line: 163
        -- upvalues: u18 (copy), u19 (copy), u23 (copy), u21 (copy)
        if u18.MusicTweens[u19] == u23 then
            u18.MusicTweens[u19] = nil;
        end;

        if u21 and p24 == Enum.PlaybackState.Completed then
            u21();
        end;
    end);
    u23:Play();

    return u23;
end;

function u1.PlayMusic(p25, p26, p27, p28) -- Line: 175
    -- upvalues: Ambience (copy)
    local MusicSound = p25:GetMusicSound(p26);

    if not MusicSound then
        return;
    end;

    MusicSound.Parent = workspace.Audio;

    if not MusicSound.IsPlaying then
        MusicSound.Volume = 0;
        MusicSound.TimePosition = Ambience.Music[p26].Start or 0;
        MusicSound:Play();
    end;

    p25:FadeMusic(p26, Ambience.Music[p26].Sound.Volume or 0.5);

    if not p28 then
        p25.ActiveMusic[p26] = true;
    end;

    p25:PreloadFollowers(p26);

    if p27 and MusicSound.IsPlaying then
        MusicSound.Ended:Wait();
    end;
end;

function u1.StopMusic(u29, u30, p31, p32) -- Line: 199
    if u30 == nil then
        u29:StopAllMusic();

        return;
    end;

    local u33 = u29.Music[u30];

    if not p32 then
        u29.ActiveMusic[u30] = nil;
    end;

    if not u33 then
        return;
    end;

    local v34 = u29:FadeMusic(u30, 0, function() -- Line: 213
        -- upvalues: u29 (copy), u30 (copy), u33 (copy)
        if not u29.ActiveMusic[u30] then
            u33:Stop();
            u33.Parent = nil;
        end;
    end);

    if p31 and v34 then
        v34.Completed:Wait();
    end;
end;

function u1.StopAllMusic(p35, p36) -- Line: 225
    local v37 = {};

    for i in pairs(p35.ActiveMusic) do
        if i ~= p36 then
            table.insert(v37, i);
        end;
    end;

    for _, v in ipairs(v37) do
        p35:StopMusic(v);
    end;
end;

function u1.PreloadFollowers(p38, p39) -- Line: 237
    -- upvalues: Ambience (copy), ContentProvider (copy)
    for i, v in pairs(Ambience.Music) do
        if type(v) == "table" and (v.Sync and v.Sync.From == p39) then
            local MusicSound = p38:GetMusicSound(i);

            if MusicSound and not MusicSound.IsLoaded then
                task.spawn(function() -- Line: 242
                    -- upvalues: ContentProvider (ref), MusicSound (copy)
                    pcall(ContentProvider.PreloadAsync, ContentProvider, { MusicSound });
                end);
            end;
        end;
    end;
end;

function u1.SyncMusic(u40, u41, u42, u43) -- Line: 250
    -- upvalues: ContentProvider (copy), RunService (copy), Ambience (copy)
    if u40.SyncPending == u41 then
        return;
    end;

    local u44 = {};
    u40.SyncToken = u44;
    u40.SyncPending = u41;
    task.spawn(function() -- Line: 257
        -- upvalues: u40 (copy), u41 (copy), ContentProvider (ref), RunService (ref), u44 (copy), u42 (copy), u43 (copy), Ambience (ref)
        local MusicSound = u40:GetMusicSound(u41);

        if MusicSound and not MusicSound.IsLoaded then
            task.spawn(function() -- Line: 260
                -- upvalues: ContentProvider (ref), MusicSound (copy)
                pcall(ContentProvider.PreloadAsync, ContentProvider, { MusicSound });
            end);
            local v45 = os.clock() + 5;

            while not MusicSound.IsLoaded and os.clock() < v45 do
                RunService.Heartbeat:Wait();

                if u40.SyncToken ~= u44 then
                    return;
                end;
            end;
        end;

        local Bar = u42.Bar;
        local v46 = u43.TimePosition % Bar;
        local v47;

        if u42.Now then
            v47 = v46;
        else
            v47 = 0;
        end;

        local v48;

        while true do
            if u42.Now then
                v48 = v47;
                break;
            end;

            RunService.Heartbeat:Wait();

            if u40.SyncToken ~= u44 then
                return;
            end;

            if not u43.IsPlaying then
                v48 = v47;
                break;
            end;

            v48 = u43.TimePosition % Bar;

            if v48 < v46 then
                break;
            end;

            v46 = v48;
        end;

        u40.SyncPending = nil;
        local v49 = Ambience.Music[u41];
        local MusicSound2 = u40:GetMusicSound(u41);

        if not MusicSound2 then
            u40.SyncToken = nil;

            return;
        end;

        local From = u42.From;

        for _, v in { u41, From } do
            if u40.MusicTweens[v] then
                u40.MusicTweens[v]:Cancel();
                u40.MusicTweens[v] = nil;
            end;
        end;

        local v50 = v49.Sound.Volume or 0.5;
        MusicSound2.Parent = workspace.Audio;
        MusicSound2.Volume = 0;
        local v51 = (v49.Start or 0) + v48;
        MusicSound2.TimePosition = v51;
        MusicSound2:Play();
        local TimePosition = u43.TimePosition;
        local v52 = os.clock() + 1;

        while MusicSound2.TimePosition <= v51 + 0.001 and os.clock() < v52 do
            RunService.Heartbeat:Wait();
        end;

        if u42.Now and u43.IsPlaying then
            local v53 = u43.TimePosition - TimePosition - (MusicSound2.TimePosition - v51);

            if v53 > 0.03 and v53 < Bar then
                MusicSound2.TimePosition = MusicSound2.TimePosition + v53;
            end;
        end;

        u40.ActiveMusic[u41] = true;
        u40.ActiveMusic[From] = nil;
        local v54 = {};

        for i in pairs(u40.ActiveMusic) do
            if i ~= u41 then
                table.insert(v54, i);
            end;
        end;

        for _, v in v54 do
            u40:StopMusic(v);
        end;

        local Volume = u43.Volume;
        local v55 = u42.Fade or 0.6;
        local os_clock_ret = os.clock();
        local v56 = false;

        while u40.SyncToken == u44 do
            local v57 = (os.clock() - os_clock_ret) / v55;
            local math_clamp_ret = math.clamp(v57, 0, 1);
            MusicSound2.Volume = v50 * math.sin(math_clamp_ret * 3.141592653589793 / 2);
            u43.Volume = Volume * math.cos(math_clamp_ret * 3.141592653589793 / 2);

            if math_clamp_ret >= 1 then
                u40.SyncToken = nil;
                v56 = true;
                break;
            end;

            RunService.Heartbeat:Wait();
        end;

        if u40.ActiveMusic[From] then
            return;
        end;

        if not v56 then
            u40:FadeMusic(From, 0, function() -- Line: 356
                -- upvalues: u40 (ref), From (copy), u43 (ref)
                if not u40.ActiveMusic[From] then
                    u43:Stop();
                    u43.Parent = nil;
                end;
            end);

            return;
        end;

        u43:Stop();
        u43.Parent = nil;
    end);
end;

function u1.Cue(u58, u59) -- Line: 366
    -- upvalues: Ambience (copy)
    local v60 = Ambience.Music[u59];
    local MusicSound = u58:GetMusicSound(u59);

    if not (v60 and MusicSound) then
        return;
    end;

    u58.SyncToken = nil;
    u58.SyncPending = nil;
    u58:StopAllMusic(u59);

    if u58.MusicTweens[u59] then
        u58.MusicTweens[u59]:Cancel();
        u58.MusicTweens[u59] = nil;
    end;

    u58.CueEnds = u58.CueEnds or {};

    if u58.CueEnds[u59] then
        u58.CueEnds[u59]:Disconnect();
    end;

    MusicSound.Parent = workspace.Audio;
    MusicSound.TimePosition = 0;
    MusicSound.Volume = v60.Sound.Volume or 0.5;
    MusicSound:Play();
    u58.ActiveMusic[u59] = true;
    u58.CueEnds[u59] = MusicSound.Ended:Once(function() -- Line: 388
        -- upvalues: u58 (copy), u59 (copy), MusicSound (copy)
        u58.CueEnds[u59] = nil;
        u58.ActiveMusic[u59] = nil;
        MusicSound.Parent = nil;
    end);
end;

function u1.Preload(p61, p62) -- Line: 395
    -- upvalues: ContentProvider (copy)
    local MusicSound = p61:GetMusicSound(p62);

    if MusicSound and not MusicSound.IsLoaded then
        task.spawn(function() -- Line: 398
            -- upvalues: ContentProvider (ref), MusicSound (copy)
            pcall(ContentProvider.PreloadAsync, ContentProvider, { MusicSound });
        end);
    end;

    return MusicSound;
end;

function u1.StartAt(p63, p64, p65, p66) -- Line: 405
    -- upvalues: Ambience (copy)
    local v67 = Ambience.Music[p64];
    local MusicSound = p63:GetMusicSound(p64);

    if not (v67 and MusicSound) then
        return nil;
    end;

    p63.SyncToken = nil;
    p63.SyncPending = nil;
    p63:StopAllMusic(p64);

    if p63.MusicTweens[p64] then
        p63.MusicTweens[p64]:Cancel();
        p63.MusicTweens[p64] = nil;
    end;

    MusicSound.Parent = workspace.Audio;
    MusicSound.Volume = p66 or (v67.Sound.Volume or 0.5);
    MusicSound.TimePosition = math.max(p65 or 0, 0);
    MusicSound:Play();
    p63.ActiveMusic[p64] = true;
    p63:PreloadFollowers(p64);

    return MusicSound;
end;

function u1.Hold(p68) -- Line: 427
    -- upvalues: Ambience (copy)
    p68.SyncToken = nil;
    p68.SyncPending = nil;
    local v69 = {};

    for i in pairs(p68.ActiveMusic) do
        local v70 = Ambience.Music[i];
        local v71 = p68.Music[i];

        if not (v70 and (v70.Once and (v71 and v71.IsPlaying))) then
            table.insert(v69, i);
        end;
    end;

    for _, v in v69 do
        p68:StopMusic(v);
    end;
end;

function u1.SetMusic(p72, p73) -- Line: 443
    -- upvalues: Ambience (copy)
    local v74;

    if p73 then
        v74 = Ambience.Music[p73];
    else
        v74 = p73;
    end;

    if v74 and v74.Silent then
        p72:Hold();

        return;
    end;

    if v74 then
        v74 = v74.Sync;
    end;

    local v75 = v74 and p72.ActiveMusic[v74.From] and p72.Music[v74.From];

    if v75 and (v75.IsPlaying and not p72.ActiveMusic[p73]) then
        p72:SyncMusic(p73, v74, v75);

        return;
    end;

    p72.SyncToken = nil;
    p72.SyncPending = nil;
    p72:StopAllMusic(p73);

    if p73 then
        p72:PlayMusic(p73);
    end;
end;

function u1.UpdateMusic(p76) -- Line: 463
    if p76.MuteMusic then
        for i, _ in pairs(p76.Music) do
            p76:StopAmbient(i);
        end;

        p76.AmbienceState = nil;
        p76.LastEventState = nil;

        return;
    end;

    p76.AmbienceState = nil;

    if p76.PreviousZone and (p76.CurrentZone and p76.CurrentZone ~= p76.PreviousZone) then
        p76:StopAmbient(p76.PreviousZone, true);
        p76:PlayAmbient(p76.CurrentZone);

        return;
    end;

    if p76.CurrentZone then
        p76:PlayAmbient(p76.CurrentZone);

        return;
    end;

    p76:StopAmbient(p76.PreviousZone, true);
end;

return u1.new();