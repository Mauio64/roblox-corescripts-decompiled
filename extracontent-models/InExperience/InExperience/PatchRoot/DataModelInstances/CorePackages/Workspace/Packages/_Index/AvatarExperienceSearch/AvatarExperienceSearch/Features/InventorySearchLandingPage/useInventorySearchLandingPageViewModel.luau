local GuiService = game:GetService("GuiService")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local Dash = require(parent.Dash)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RoactUtils = require(parent.RoactUtils)
local wasLastInputGamepad = RoactUtils.wasLastInputGamepad
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens

local InventoryRecentSearchTermsAppStorage = require(AvatarExperienceSearch.Utils.InventoryRecentSearchTermsAppStorage)
require(AvatarExperienceSearch.Components.SuggestedItemList)
local SuggestedItemTypeEnum = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)
require(script.Parent.InventorySearchLandingPageView)

local v = {
	placeholder = "Feature.Avatar.Placeholder.SearchInventory",
	recentSearchesTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches"
}

local function mapTokens(p)
	return { horizontalPadding = p.Size.Size_300 }
end

local function useInventorySearchLandingPageViewModel(data)
	local v2 = useLocalization(v)
	local v3 = useDesignTokens(mapTokens)

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local initialQuery = data.initialQuery or ""
	local state, setState = React.useState(initialQuery)
	local state2, setState2 = React.useState(InventoryRecentSearchTermsAppStorage.getTerms)

	local onSubmitQuery = React.useCallback(function(p: string)
		local trimmed = Dash.trim(p)

		if trimmed == "" then
			return
		end

		setState2(InventoryRecentSearchTermsAppStorage.addTerm(trimmed))
		data.onSubmitQuery(trimmed)
	end, { data.onSubmitQuery })

	local onClearQuery = React.useCallback(function()
		setState("")
	end, {})

	local recentTerms = React.useMemo(function()
		local result = {}

		for _, text in InventoryRecentSearchTermsAppStorage.findTermsForQuery(state) do
			table.insert(result, {
				text = text,
				type = SuggestedItemTypeEnum.Recent,
				onActivate = function()
					onSubmitQuery(text)
				end,
				onRemove = function()
					setState2(InventoryRecentSearchTermsAppStorage.removeTerm(text))

					if wasLastInputGamepad() and ref.current then
						GuiService.SelectedCoreObject = ref.current
					end
				end
			})
		end

		return result
	end, { state, state2, onSubmitQuery })

	return {
		initialQuery = initialQuery,
		placeholder = v2.placeholder,
		recentSearchesTitle = v2.recentSearchesTitle,
		hasQuery = state ~= "",
		recentTerms = recentTerms,
		shouldShowEmptyState = #recentTerms == 0 and state == "",
		padding = {
			top = data.statusBarHeight or 0,
			left = v3.horizontalPadding,
			right = v3.horizontalPadding
		},
		searchBarRef = ref,
		firstRecentTermRef = ref2,
		onChangeQuery = setState,
		onSubmitQuery = onSubmitQuery,
		onClearQuery = onClearQuery,
		onCancel = data.onCancel
	}
end

return useInventorySearchLandingPageViewModel
