local LSM = LibStub("LibSharedMedia-3.0")
local ruRU, western = LSM.LOCALE_BIT_ruRU, LSM.LOCALE_BIT_western

local SOUNDS_BASE_PATH  = "Interface\\AddOns\\Beamladen_SharedMedia\\sounds\\"
local FONTS_BASE_PATH  = "Interface\\AddOns\\Beamladen_SharedMedia\\fonts\\"
local TEXTURES_BASE_PATH = "Interface\\AddOns\\Beamladen_SharedMedia\\textures\\"

function AddPrefixBeamladen(label)
    return "|cFFFF7C0A" .. label .. "|r"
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
    { "Act - 8bit", "act_8bit.ogg" },
    { "Act - Card Draw", "act_card_draw.ogg" },
    { "Act - Click Double On", "act_click_double_on.ogg" },
    { "Act - Cough", "act_cough.ogg" },
    { "Act - Drill Whizz", "act_drill_whizz.ogg" },
    { "Act - Fall Quick", "act_fall_quick.ogg" },
    { "Act - Finger Click", "act_finger_click.ogg" },
    { "Act - Glass Ping Big", "act_glass_ping_big.ogg" },
    { "Act - Harpsichord Chime Positive", "act_harpsichord_chime_positive.ogg" },
    { "Act - Horror Sting", "act_horror_sting.ogg" },
    { "Act - Match Synth", "act_match_synth.ogg" },
    { "Act - Match Xylophone", "act_match_xylophone.ogg" },
    { "Act - Musicbox Positive", "act_musicbox_positive.ogg" },
    { "Act - Piano Chime Positive", "act_piano_chime_positive.ogg" },
    { "Act - Pop 1", "act_pop_1.ogg" },
    { "Act - Punch", "act_punch.ogg" },
    { "Act - Punch 2", "act_punch_2.ogg" },
    { "Act - Punch 3", "act_punch_3.ogg" },
    { "Act - Reload Heavy", "act_reload_heavy.ogg" },
    { "Act - Reload Shotgun", "act_reload_shotgun.ogg" },
    { "Act - Swipe", "act_swipe.ogg" },
    { "Act - Undesired Effect", "act_undesired_effect.ogg" },
    { "Act - Vibraphone", "act_vibraphone.ogg" },
    { "Act - Xylophone", "act_xylophone.ogg" },
    { "CS - Ammo", "cs_ammo.ogg" },
    { "CS - AWP Reload", "cs_awp_reload.ogg" },
    { "CS - Health Drop", "cs_health_drop.ogg" },
    { "CS - Rikoshet", "cs_rikoshet.ogg" },
    { "CS - USP Loud", "cs_usp_loud.ogg" },
    { "CS - USP Loud 2", "cs_usp_loud_2.ogg" },
    { "Say - Add", "say_add.ogg" },
    { "Say - Adds", "say_adds.ogg" },
    { "Say - AOE", "say_aoe.ogg" },
    { "Say - Bait", "say_bait.ogg" },
    { "Say - Beam", "say_beam.ogg" },
    { "Say - Bloodlust", "say_bloodlust.ogg" },
    { "Say - Bomb", "say_bomb.ogg" },
    { "Say - Bombs", "say_bombs.ogg" },
    { "Say - Clear", "say_clear.ogg" },
    { "Say - Collect", "say_collect.ogg" },
    { "Say - Dance", "say_dance.ogg" },
    { "Say - Debuff", "say_debuff.ogg" },
    { "Say - Defensive", "say_defensive.ogg" },
    { "Say - Dispell", "say_dispell.ogg" },
    { "Say - Damage Phase", "say_dmg.ogg" },
    { "Say - Dodge", "say_dodge.ogg" },
    { "Say - Don't Move", "say_dontmove.ogg" },
    { "Say - Feet", "say_feet.ogg" },
    { "Say - Fixate", "say_fixate.ogg" },
    { "Say - Frontal", "say_frontal.ogg" },
    { "Say - Gate", "say_gate.ogg" },
    { "Say - Hide", "say_hide.ogg" },
    { "Say - Intermission", "say_intermission.ogg" },
    { "Say - Interrupt", "say_interrupt.ogg" },
    { "Say - Jump", "say_jump.ogg" },
    { "Say - Knockback", "say_knockback.ogg" },
    { "Say - Move", "say_move.ogg" },
    { "Say - Run", "say_run.ogg" },
    { "Say - Soak", "say_soak.ogg" },
    { "Say - Spread", "say_spread.ogg" },
    { "Say - Stack", "say_stack.ogg" },
    { "Say - Stopcast", "say_stopcast.ogg" },
    { "Say - Switch", "say_switch.ogg" },
    { "Say - Targeted", "say_targeted.ogg" },
    { "Say - Time Spiral", "say_timespiral.ogg" },
    { "Say - Wave", "say_wave.ogg" }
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