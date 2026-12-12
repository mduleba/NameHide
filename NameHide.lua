local addon = CreateFrame("Frame")
 
local getCVar = C_CVar.GetCVar
local setCVar = C_CVar.SetCVar

local nameCVars = {
    "UnitNameNPC",
    "UnitNameOwn",
    "UnitNameFocused",
    "UnitNameHostleNPC",
    "UnitNameGuildTitle",
    "UnitNamePlayerGuild",
    "UnitNameEnemyPetName",
    "UnitNameEnemyTotemName",
    "UnitNameForceHideMinus",
    "UnitNameInteractiveNPC",
    "UnitNamePlayerPVPTitle",
    "UnitNameEnemyPlayerName",
    "UnitNameEnemyMinionName",
    "UnitNameFriendlyPetName",
    "UnitNameEnemyGuardianName",
    "UnitNameFriendlyTotemName",
    "UnitNameFriendlyMinionName",
    "UnitNameFriendlyPlayerName",
    "UnitNameFriendlyGuardianName",
    "UnitNameNonCombatCreatureName",
}
 
NameHideDB = NameHideDB or {}
 
local function Restore()
    if not NameHideDB.active then return end
 
    for cvar, value in pairs(NameHideDB.original or {}) do
        setCVar(cvar, value)
    end
 
    NameHideDB.original = {}
    NameHideDB.active = false
 
    print("|cff00ff00NameHide: Names restored.|r")
end
 
local function Hide()
    if NameHideDB.active then return end
 
    NameHideDB.original = {}
 
    for _, cvar in ipairs(nameCVars) do
        local value = getCVar(cvar)
 
        if value ~= nil then
            NameHideDB.original[cvar] = value
        end
    end
 
    NameHideDB.active = true
 
    for cvar in pairs(NameHideDB.original) do
        setCVar(cvar, "0")
    end
 
    print("|cff00ff00NameHide: Names hidden.|r")
end
 
local function Update()
    local enemies = getCVar("nameplateShowEnemies")
    local friends = getCVar("nameplateShowFriendlyPlayers")
    if enemies == nil or friends == nil then return end

    if enemies == "0" and friends == "0" then
        Hide()
    else
        Restore()
    end
end

addon:RegisterEvent("PLAYER_LOGIN")
addon:SetScript("OnEvent", function()
    -- Settings may have been reloaded since the previous session.
    Restore()
    Update()

    -- Also catch changes from keybinds and other addons that emit no CVAR_UPDATE.
    C_Timer.NewTicker(0.5, Update)
end)
