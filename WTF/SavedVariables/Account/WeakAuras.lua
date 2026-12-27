
WeakAurasSaved = {
["dynamicIconCache"] = {
},
["editor_tab_spaces"] = 4,
["login_squelch_time"] = 10,
["registered"] = {
},
["editor_font_size"] = 12,
["lastArchiveClear"] = 1798321225,
["minimap"] = {
["hide"] = false,
},
["lastUpgrade"] = 1798321226,
["dbVersion"] = 89,
["migrationCutoff"] = 730,
["features"] = {
},
["displays"] = {
["Druid autoshift"] = {
["outline"] = "OUTLINE",
["authorOptions"] = {
},
["displayText"] = "",
["shadowYOffset"] = -1,
["anchorPoint"] = "CENTER",
["displayText_format_p_time_format"] = 0,
["customTextUpdate"] = "event",
["automaticWidth"] = "Auto",
["actions"] = {
["start"] = {
},
["finish"] = {
},
["init"] = {
["do_custom"] = true,
["custom"] = "local protectedSpecs = {\n    [102] = true, -- Balance\n    [103] = true, -- Feral\n    [104] = true, -- Guardian\n}\n\nfunction UpdateAutoUnshift()\n    local _, class = UnitClass(\"player\")\n    \n    if class ~= \"DRUID\" then\n        return\n    end\n    \n    local specIndex = GetSpecialization()\n    if not specIndex then\n        return\n    end\n    \n    local specID = GetSpecializationInfo(specIndex)\n    local inCombat = UnitAffectingCombat(\"player\")\n    \n    local value = (inCombat and protectedSpecs[specID]) and 0 or 1\n    \n    if GetCVar(\"autoUnshift\") ~= tostring(value) then\n        C_CVar.SetCVar(\"autoUnshift\", value)\n    end\nend",
},
},
["triggers"] = {
{
["trigger"] = {
["type"] = "custom",
["subeventSuffix"] = "_CAST_START",
["event"] = "Health",
["subeventPrefix"] = "SPELL",
["debuffType"] = "HELPFUL",
["unit"] = "player",
["custom"] = "function(event, unit)\n    if event == \"PLAYER_SPECIALIZATION_CHANGED\"\n        and unit ~= \"player\" then\n        return\n    end\n\n    UpdateAutoUnshift()\nend",
["names"] = {
},
["custom_type"] = "event",
["events"] = "PLAYER_ENTERING_WORLD,PLAYER_SPECIALIZATION_CHANGED,PLAYER_REGEN_DISABLED,PLAYER_REGEN_ENABLED",
["spellIds"] = {
},
["custom_hide"] = "timed",
},
["untrigger"] = {
},
},
["disjunctive"] = "any",
["activeTriggerMode"] = -10,
},
["displayText_format_p_format"] = "timed",
["internalVersion"] = 89,
["selfPoint"] = "BOTTOM",
["font"] = "Friz Quadrata TT",
["subRegions"] = {
{
["type"] = "subbackground",
},
},
["load"] = {
["talent"] = {
["multi"] = {
},
},
["spec"] = {
["multi"] = {
},
},
["class"] = {
["multi"] = {
},
},
["size"] = {
["multi"] = {
},
},
},
["fontSize"] = 12,
["shadowXOffset"] = 1,
["regionType"] = "text",
["animation"] = {
["start"] = {
["easeStrength"] = 3,
["type"] = "none",
["duration_type"] = "seconds",
["easeType"] = "none",
},
["main"] = {
["easeStrength"] = 3,
["type"] = "none",
["duration_type"] = "seconds",
["easeType"] = "none",
},
["finish"] = {
["easeStrength"] = 3,
["type"] = "none",
["duration_type"] = "seconds",
["easeType"] = "none",
},
},
["displayText_format_p_time_precision"] = 1,
["displayText_format_p_time_mod_rate"] = true,
["conditions"] = {
},
["color"] = {
1,
1,
1,
1,
},
["justify"] = "LEFT",
["displayText_format_p_time_dynamic_threshold"] = 60,
["id"] = "Druid autoshift",
["yOffset"] = 0,
["frameStrata"] = 1,
["anchorFrameType"] = "SCREEN",
["config"] = {
},
["uid"] = "jiT8Su7ABJF",
["wordWrap"] = "WordWrap",
["xOffset"] = 0,
["shadowColor"] = {
0,
0,
0,
1,
},
["fixedWidth"] = 200,
["information"] = {
},
["displayText_format_p_time_legacy_floor"] = false,
},
["Disable talking head"] = {
["outline"] = "OUTLINE",
["authorOptions"] = {
},
["displayText"] = "",
["shadowYOffset"] = -1,
["anchorPoint"] = "CENTER",
["displayText_format_p_time_format"] = 0,
["customTextUpdate"] = "event",
["automaticWidth"] = "Auto",
["actions"] = {
["start"] = {
},
["init"] = {
["do_custom"] = true,
["custom"] = "if not TalkingHeadFrame then\n    C_AddOns.LoadAddOn(\"Blizzard_TalkingHeadUI\")\nend\n\nif TalkingHeadFrame and not aura_env.hooked then\n    aura_env.hooked = true\n    \n    hooksecurefunc(TalkingHeadFrame, \"PlayCurrent\", function()\n            TalkingHeadFrame:Hide()\n    end)\nend",
},
["finish"] = {
},
},
["triggers"] = {
{
["trigger"] = {
["custom_hide"] = "timed",
["type"] = "unit",
["use_alwaystrue"] = true,
["subeventSuffix"] = "_CAST_START",
["spellIds"] = {
},
["use_absorbMode"] = true,
["event"] = "Conditions",
["use_unit"] = true,
["custom"] = "function(event)\n    TalkingHeadFrame:Hide()\n    return true\nend",
["custom_type"] = "status",
["events"] = "PLAYER_ENTERING_WORLD",
["names"] = {
},
["unit"] = "player",
["use_absorbHealMode"] = true,
["subeventPrefix"] = "SPELL",
["debuffType"] = "HELPFUL",
},
["untrigger"] = {
},
},
["activeTriggerMode"] = -10,
},
["displayText_format_p_format"] = "timed",
["internalVersion"] = 89,
["selfPoint"] = "BOTTOM",
["font"] = "Friz Quadrata TT",
["subRegions"] = {
{
["type"] = "subbackground",
},
},
["load"] = {
["size"] = {
["multi"] = {
},
},
["spec"] = {
["multi"] = {
},
},
["class"] = {
["multi"] = {
},
},
["talent"] = {
["multi"] = {
},
},
},
["fontSize"] = 12,
["shadowXOffset"] = 1,
["regionType"] = "text",
["displayText_format_p_time_legacy_floor"] = false,
["displayText_format_p_time_precision"] = 1,
["displayText_format_p_time_mod_rate"] = true,
["fixedWidth"] = 200,
["color"] = {
1,
1,
1,
1,
},
["justify"] = "LEFT",
["xOffset"] = 0,
["id"] = "Disable talking head",
["wordWrap"] = "WordWrap",
["frameStrata"] = 1,
["anchorFrameType"] = "SCREEN",
["uid"] = "JyxOmtYoeY3",
["config"] = {
},
["yOffset"] = 0,
["displayText_format_p_time_dynamic_threshold"] = 60,
["shadowColor"] = {
0,
0,
0,
1,
},
["conditions"] = {
},
["information"] = {
},
["animation"] = {
["start"] = {
["type"] = "none",
["easeStrength"] = 3,
["duration_type"] = "seconds",
["easeType"] = "none",
},
["main"] = {
["type"] = "none",
["easeStrength"] = 3,
["duration_type"] = "seconds",
["easeType"] = "none",
},
["finish"] = {
["type"] = "none",
["easeStrength"] = 3,
["duration_type"] = "seconds",
["easeType"] = "none",
},
},
},
},
["historyCutoff"] = 730,
["editor_theme"] = "Monokai",
}
