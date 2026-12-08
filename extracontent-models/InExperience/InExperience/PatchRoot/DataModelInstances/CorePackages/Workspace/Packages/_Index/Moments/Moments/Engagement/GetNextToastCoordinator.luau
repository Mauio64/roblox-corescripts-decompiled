local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Signals = require(parent.Signals)
local MomentsPostNextToast = require(parent.DataHydration.MomentsPostNextToast)

local GetToastStore = require(Moments.Stores.GetToastStore)
local GetUploadStore = require(Moments.Stores.GetUploadStore)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local createNextToastCoordinator = require(script.createNextToastCoordinator)

local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local SharedFlags = require(parent.SharedFlags)
local GetPostStatusCardStore

if SharedFlags.FFlagMomentsPostFeedback then
	GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)
else
	GetPostStatusCardStore = nil
end

local getPostInsightsPageStore

if FFlagMomentsCreatorAnalytics then
	getPostInsightsPageStore = require(Moments.Components.PostInsights.getPostInsightsPageStore)
else
	getPostInsightsPageStore = nil
end

local function createSessionCoordinator()
	local toastStore = GetToastStore(false)
	local uploadStore = GetUploadStore(false)
	local commentsSheetStore = getCommentsSheetStore(false)
	local experienceDetailsSheetStore = getExperienceDetailsSheetStore(false)
	local v

	if getPostInsightsPageStore == nil then
		v = nil
	else
		v = getPostInsightsPageStore(false)
	end

	local v2

	if GetPostStatusCardStore == nil then
		v2 = nil
	else
		v2 = GetPostStatusCardStore(false)
	end

	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)

	local v3 = {
		postNextToast = MomentsPostNextToast,
		getHasOtherToast = function(p)
			local v3 = #toastStore.getToasts(p) > 0

			local v4 = FFlagMomentsLinkCopiedOnce and toastStore.getHasPendingReplacement(p)
			local v5 = v2 ~= nil and #v2.getCards(p) > 0
			return v3 or v4 or v5
		end,
		getIsUploading = function(p): boolean
			return uploadStore.getState(p) == "Uploading"
		end,
		getIsCoveringSheetOpen = function(p)
			local isOpen = commentsSheetStore.getIsOpen(p)
			local isOpen2 = experienceDetailsSheetStore.getIsOpen(p)
			local v3 = v ~= nil and v.getIsOpen(p)
			return isOpen or isOpen2 or v3
		end,
		onAppHidden = 0,
		onAppShown = 0
	}
	local onAppHidden

	if success then
		onAppHidden = result.OnHide
	end

	v3.onAppHidden = onAppHidden
	local onAppShown

	if success then
		onAppShown = result.OnUnhide
	end

	v3.onAppShown = onAppShown
	return createNextToastCoordinator(v3)
end

return Signals.createComputed(function(_)
	return createSessionCoordinator()
end)
