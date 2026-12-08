local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local MomentsPostNextToast = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsPostNextToast")

local GetToastStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore")
local GetUploadStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetUploadStore")
local getCommentsSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/Sheet/getCommentsSheetStore")
local getExperienceDetailsSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/ExperienceDetailsSheet/Sheet/getExperienceDetailsSheetStore")
local createNextToastCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/GetNextToastCoordinator/createNextToastCoordinator")

local FFlagMomentsCreatorAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorAnalytics")
local FFlagMomentsLinkCopiedOnce = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsLinkCopiedOnce")
local v5 = if require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagMomentsPostFeedback then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetPostStatusCardStore") else nil

local v6 = if FFlagMomentsCreatorAnalytics then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/getPostInsightsPageStore") else nil

local function createSessionCoordinator()
	local v7 = GetToastStore(false)
	local v8 = GetUploadStore(false)
	local v9 = getCommentsSheetStore(false)
	local v10 = getExperienceDetailsSheetStore(false)
	local v11 = if v6 ~= nil then v6(false) else nil
	local v12 = if v5 ~= nil then v5(false) else nil
	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)

	local v14 = {
		postNextToast = MomentsPostNextToast,
		getHasOtherToast = function(p2)
			local v15 = #v7.getToasts(p2) > 0

			local v16 = FFlagMomentsLinkCopiedOnce and v7.getHasPendingReplacement(p2)
			local v17 = v12 ~= nil and #v12.getCards(p2) > 0
			return v15 or v16 or v17
		end,
		getIsUploading = function(p2): boolean
			return v8.getState(p2) == "Uploading"
		end,
		getIsCoveringSheetOpen = function(p2)
			local isOpen = v9.getIsOpen(p2)
			local isOpen2 = v10.getIsOpen(p2)
			local v15 = v11 ~= nil and v11.getIsOpen(p2)
			return isOpen or isOpen2 or v15
		end,
		onAppHidden = 0,
		onAppShown = 0
	}

	local v15 = if success then result.OnHide else nil
	v14.onAppHidden = v15
	local v16 = if success then result.OnUnhide else nil
	v14.onAppShown = v16
	return createNextToastCoordinator(v14)
end

return Signals.createComputed(function(p2)
	return createSessionCoordinator()
end)
