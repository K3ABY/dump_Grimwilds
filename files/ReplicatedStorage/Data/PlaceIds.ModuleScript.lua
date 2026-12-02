-- Decompiled with Potassium's decompiler.

local v1 = {
    Universes = {
        [9926275858] = {
            Lobby = 131265944306448,
            Run = 80862109700822,
            Live = true
        },
        [10778841567] = {
            Lobby = 74765505540533,
            Run = 139607741720963,
            Live = false
        }
    }
};
local v2 = v1.Universes[game.GameId] or v1.Universes[9926275858];
v1.Lobby = v2.Lobby;
v1.Run = v2.Run;
v1.Live = v2.Live;
v1.Keys = {};

for _, v in v1.Universes do
    v1.Keys[v.Lobby] = "Lobby";
    v1.Keys[v.Run] = "Run";
end;

return v1;