local GuiService = game:GetService("GuiService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Dash")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Localization").Hooks.useLocalization
local wasLastInputGamepad = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/RoactUtils").wasLastInputGamepad
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Style").useDesignTokens

local InventoryRecentSearchTermsAppStorage = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/InventoryRecentSearchTermsAppStorage")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Components/SuggestedItemList")
local SuggestedItemTypeEnum = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Enums/SuggestedItemTypeEnum")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/InventorySearchLandingPage/InventorySearchLandingPageView")

local v5 = {
	placeholder = "Feature.Avatar.Placeholder.SearchInventory",
	recentSearchesTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches"
}

local function mapTokens(p2)
	return { horizontalPadding = p2.Size.Size_300 }
end

local function useInventorySearchLandingPageViewModel(data)
	local v6 = useLocalization(v5)
	local v7 = useDesignTokens(mapTokens)

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local initialQuery = data.initialQuery or ""
	local state, setState = React.useState(initialQuery)
	local state2, setState2 = React.useState(InventoryRecentSearchTermsAppStorage.getTerms)

	local v8 = React.useCallback(function(p2)
		local trimmed = Dash.trim(p2)

		if trimmed == "" then
			return
		end

		setState2(InventoryRecentSearchTermsAppStorage.addTerm(trimmed))
		data.onSubmitQuery(trimmed)
	end, { data.onSubmitQuery })

	local v9 = React.useCallback(function()
		setState("")
	end, {})

	local v10 = React.useMemo(function()
		local result = {}

		for k, v11 in InventoryRecentSearchTermsAppStorage.findTermsForQuery(state) do
			table.insert(result, {
				text = v11,
				type = SuggestedItemTypeEnum.Recent,
				onActivate = function()
					v8(v11)
				end,
				onRemove = function()
					setState2(InventoryRecentSearchTermsAppStorage.removeTerm(v11))

					if wasLastInputGamepad() and ref.current then
						GuiService.SelectedCoreObject = ref.current
					end
				end
			})
		end

		return result
	end, { state, state2, v8 })

	return {
		initialQuery = initialQuery,
		placeholder = v6.placeholder,
		recentSearchesTitle = v6.recentSearchesTitle,
		hasQuery = state ~= "",
		recentTerms = v10,
		shouldShowEmptyState = #v10 == 0 and state == "",
		padding = {
			top = data.statusBarHeight or 0,
			left = v7.horizontalPadding,
			right = v7.horizontalPadding
		},
		searchBarRef = ref,
		firstRecentTermRef = ref2,
		onChangeQuery = setState,
		onSubmitQuery = v8,
		onClearQuery = v9,
		onCancel = data.onCancel
	}
end

return useInventorySearchLandingPageViewModel
