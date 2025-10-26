--[[
powerplanpicker.lua
author: dkoch5594
created: 2025-10-26
description: for use with powerplanpicker rainmeter skin: 
  displays current power plan and allows user to select a new one
  uses powercfg native windows utility
]]--

-- TODO: figure out how to tell when battery saver is on

-- default power plan GUIDs
-- see powercfg /aliases
PP_high_performance = "8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c" -- SCHEME_MIN
PP_balanced = "381b4222-f694-41f0-9685-ff5bb260df2e" -- SCHEME_BALANCED
PP_power_saver = "a1841308-3541-4fab-bc81-f71556f20b4a" -- SCHEME_MAX

function GetActiveScheme()
    local guid = nil
    local handle = io.popen('powercfg /getactivescheme')
    if handle ~= nil
    then
        local result = handle:read("*all")
        guid = string.match(result, "Power Scheme GUID: (%g+)")
        if guid == nil
        then
            guid = 'Did not find GUID in result: '..result
            print('Error: ' .. guid)
        end
    else
        guid = 'Did not get io.popen handle'
        print('Error: ' .. guid)
    end
    return guid
end

function SetActive(scheme_guid)
    return os.execute('powercfg /s '..scheme_guid)
end

function SetHighPerformance()
    return SetActive(PP_high_performance)
end

function SetBalanced()
    return SetActive(PP_balanced)
end

function SetPowerSaver()
    return SetActive(PP_power_saver)
end

function Update()
    return GetActiveScheme()
end