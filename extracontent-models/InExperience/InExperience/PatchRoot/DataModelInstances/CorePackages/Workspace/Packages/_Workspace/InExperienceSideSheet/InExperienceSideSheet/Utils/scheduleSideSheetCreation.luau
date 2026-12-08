local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Signals = require(parent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)

local SideSheetLoadBehavior = Constants.SideSheetLoadBehavior
local FIntSideSheetLoadBehavior = Flags.FIntSideSheetLoadBehavior

local v = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.Startup
local v2 = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.AfterGameLoaded

local v3 = {}

local function getGameLoadState()
	return {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}
end

local function scheduleSideSheetCreation(callback, p)
	local v4 = p or {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}

	if v or v2 and v4.isLoaded() then
		callback()
		return
	end

	local flag = false
	local v5 = nil
	local loadedConnection = nil
	local function createOnce()
		if flag then
			return
		end

		flag = true
		v3[createOnce] = nil

		if v5 then
			v5()
			v5 = nil
		end

		if loadedConnection then
			loadedConnection:Disconnect()
			loadedConnection = nil
		end

		callback()
	end

	v3[createOnce] = true

	v5 = Signals.createEffect(function(p2)
		if getSideSheetVisibility(p2) then
			task.defer(createOnce)
		end
	end)

	if v2 then
		loadedConnection = v4.loaded:Once(createOnce)
	end
end

return scheduleSideSheetCreation
