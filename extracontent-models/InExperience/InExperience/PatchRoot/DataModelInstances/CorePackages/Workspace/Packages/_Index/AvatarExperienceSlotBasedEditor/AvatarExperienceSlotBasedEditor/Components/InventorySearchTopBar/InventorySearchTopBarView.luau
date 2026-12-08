local parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local View = Foundation.View

local AvatarExperienceSearch = require(parent.AvatarExperienceSearch)
local SearchBar = AvatarExperienceSearch.Components.SearchBar

local function InventorySearchTopBarView(props)
	return React.createElement(View, { tag = "col align-y-center size-full padding-x-small" }, {
		SearchBar = React.createElement(SearchBar, {
			text = props.query,
			showCancelButton = true,
			useTopBarInputBackground = true,
			onFocus = props.onFocus,
			onClear = props.onClear,
			onCancel = props.onCancel,
			ref = props.searchBarRef
		})
	})
end

return InventorySearchTopBarView
