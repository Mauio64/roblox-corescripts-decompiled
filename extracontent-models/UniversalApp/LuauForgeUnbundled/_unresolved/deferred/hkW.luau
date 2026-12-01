local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local ixpServiceWrapper = require("@luauforge/bundled/fGe").IXPServiceWrapper
local module = require("@luauforge/bundled/dXd")

local v5 = { All = "All", Categories = "Categories", None = "None" }
local v6 = {
	tabs = require("@luauforge/deferred/hkX"),
	selectedTileAutoplay = require("@luauforge/deferred/hkY"),
	isExposureLoggingEnabled = require("@luauforge/deferred/hkZ"),
	exposureLayer = require("@luauforge/deferred/hla"),
	logExposure = function(p2)
		ixpServiceWrapper:LogFlagLinkedUserLayerExposure(p2)
	end
}

local v7 = v6
local v8 = nil
local v9 = false

local v10 = {}

function v10.read()
	if v8 then
		return v8
	end

	local v11 = {
		tabs = v5[v7.tabs] or "None",
		selectedTileAutoplay = v7.selectedTileAutoplay
	}

	v8 = v11
	return v11
end

function v10.isSelectedTileAutoplayEnabled()
	return v10.read().selectedTileAutoplay
end

function v10.getPageGroup(p2, p3): nil | string
	if p2 == avatarScreen.CatalogSearch then
		return "Search"
	end

	if p2 ~= avatarScreen.Catalog or p3 == nil then
		return nil
	end

	if p3 == module.DefaultCatalogCategoryId then
		return "All"
	end

	return "Category"
end

function v10.isAllowedOnPage(p2, p3): boolean
	if p2 == "All" then
		return p3 == "All"
	elseif p2 == "Categories" then
		return p3 == "Category" or p3 == "Search"
	end

	return false
end

function v10.isExposureLoggingPending()
	local v11 = not v9 and v7.isExposureLoggingEnabled

	if v11 then
		v11 = not (v7.exposureLayer == "") and v5[v7.tabs] ~= nil
	end

	return v11
end

function v10.logExposureOnce()
	if not v10.isExposureLoggingPending() then
		return
	end

	v9 = true
	v7.logExposure(v7.exposureLayer)
end

function v10.setDependenciesForTesting(p2)
	v7 = p2 or v6
	v8 = nil
	v9 = false
end

return v10
