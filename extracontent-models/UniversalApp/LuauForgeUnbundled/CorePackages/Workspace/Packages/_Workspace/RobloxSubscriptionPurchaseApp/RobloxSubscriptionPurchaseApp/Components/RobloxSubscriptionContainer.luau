local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Foundation")

local PromptState = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Enums/PromptState")
local RobloxSubscriptionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Store/RobloxSubscriptionStore")

local completeRobloxSubscriptionUpsellFlow = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Actions/completeRobloxSubscriptionUpsellFlow")

local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SignalsReact")

local useNativePurchaseFinishedListener = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/useNativePurchaseFinishedListener")
local useRobloxSubscriptionChangedListener = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/useRobloxSubscriptionChangedListener")
local useSubscriptionPollingTimeoutGuard = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/useSubscriptionPollingTimeoutGuard")
local useMembershipConfigChangePoller = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/useMembershipConfigChangePoller")
local fFlagPlusMembershipConfigChangeCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagPlusMembershipConfigChangeCheck
local fFlagOnboardingSheetLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetLayout

local sheet = Foundation.Sheet
local dialogSize = Foundation.Enums.DialogSize

local BlackbirdSheetContent = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Components/BlackbirdSheetContent")
local ErrorSheetContent = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Components/ErrorSheetContent")

local errorSet = { [PromptState.Error] = true }

local set = {
	[PromptState.SubscriptionPurchaseUIReady] = true,
	[PromptState.SubscriptionPurchaseInProgress] = true,
	[PromptState.SubscriptionStatusPolling] = true,
	[PromptState.Error] = true
}

local function RobloxSubscriptionContainer()
	local v5 = RobloxSubscriptionStore.get()
	local v6 = SignalsReact.useSignalState(v5.getPromptState)

	useNativePurchaseFinishedListener()
	useRobloxSubscriptionChangedListener()
	useSubscriptionPollingTimeoutGuard()

	if fFlagPlusMembershipConfigChangeCheck then
		useMembershipConfigChangePoller()
	end

	local v7 = BlackbirdSheetContent()
	local v8 = ErrorSheetContent()

	if errorSet[v6] == true then
		v7 = v8
	end

	local v9

	if set[v6] ~= true then
		return v9
	end

	local createElement = React.createElement
	local root = sheet.Root
	local v10 = {
		onClose = function()
			completeRobloxSubscriptionUpsellFlow()
		end,
		preferCenterSheet = true,
		size = dialogSize.Medium
	}
	local v11 = { Header = v7.Header, FullBleed = 0, Content = 0, Actions = 0 }
	local v12 = if fFlagOnboardingSheetLayout then v7.FullBleed else nil
	v11.FullBleed = v12
	v11.Content = v7.Content
	v11.Actions = v7.Actions
	v9 = createElement(root, v10, v11) or nil

	return v9
end

return RobloxSubscriptionContainer
