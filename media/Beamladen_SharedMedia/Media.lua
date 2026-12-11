local LSM = LibStub("LibSharedMedia-3.0")
local ruRU, western = LSM.LOCALE_BIT_ruRU, LSM.LOCALE_BIT_western

local SOUNDS_BASE_PATH  = "Interface\\AddOns\\Beamladen_SharedMedia\\sounds\\"
local FONTS_BASE_PATH  = "Interface\\AddOns\\Beamladen_SharedMedia\\fonts\\"
local TEXTURES_BASE_PATH = "Interface\\AddOns\\Beamladen_SharedMedia\\textures\\"

function AddPrefixBeamladen(label)
    return "|cFFFF7C0ABeamladen - " .. label .. "|r"
end

-- ----- 
-- BACKGROUND 
-- ----- 

-- ----- 
--  BORDER 
-- ---- 

-- -----
--   FONT
-- -----
local FONTS = {
    { "ITCAvantGardeGothicDemi", "ITCAvantGardeGothicDemi.ttf", ruRU + western }
}
for _, entry in ipairs(FONTS) do
    local label, file, locale_bit = entry[1], entry[2], entry[3]
    LSM:Register("font", AddPrefixBeamladen(label), FONTS_BASE_PATH .. file, locale_bit)
end

-- -----
--   SOUND
-- -----
local SOUNDS = {
    { "Add", "add.ogg" },
    { "Adds", "adds.ogg" },
    { "AOE", "aoe.ogg" },
    { "Bait", "bait.ogg" },
    { "Beam", "beam.ogg" },
    { "Bloodlust", "bloodlust.ogg" },
    { "Bomb", "bomb.ogg" },
    { "Bombs", "bombs.ogg" },
    { "Clear", "clear.ogg" },
    { "Collect", "collect.ogg" },
    { "Dance", "dance.ogg" },
    { "Debuff", "debuff.ogg" },
    { "Deffensive", "deffensive.ogg" },
    { "Dispell", "dispell.ogg" },
    { "Damage Phase", "dmg.ogg" },
    { "Dodge", "dodge.ogg" },
    { "Don't Move", "dontmove.ogg" },
    { "Feet", "feet.ogg" },
    { "Fixate", "fixate.ogg" },
    { "Frontal", "frontal.ogg" },
    { "Gate", "gate.ogg" },
    { "Hide", "hide.ogg" },
    { "Intermission", "intermission.ogg" },
    { "Interrupt", "interrupt.ogg" },
    { "Jump", "jump.ogg" },
    { "Knockback", "knockback.ogg" },
    { "Move", "move.ogg" },
    { "Run", "run.ogg" },
    { "Soak", "soak.ogg" },
    { "Spread", "spread.ogg" },
    { "Stack", "stack.ogg" },
    { "Stopcast", "stopcast.ogg" },
    { "Switch", "switch.ogg" },
    { "Targeted", "targeted.ogg" },
    { "Time Spiral", "timespiral.ogg" },
    { "Wave", "wave.ogg" },
}
for _, entry in ipairs(SOUNDS) do
    local label, file = entry[1], entry[2]
    LSM:Register("sound", AddPrefixBeamladen(label), SOUNDS_BASE_PATH .. file)
end

-- -----
--   STATUSBAR
-- -----
local STATUS_BARS = {
    { "Arrows Target", "Arrows_Target.tga" },
    { "Arrows Mouseover", "Arrows_Mouseover.tga" },
}
for _, entry in ipairs(STATUS_BARS) do
    local label, file = entry[1], entry[2]
    LSM:Register("statusbar", AddPrefixBeamladen(label), TEXTURES_BASE_PATH .. file)
end