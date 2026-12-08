local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/React")
local view = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/Foundation").View

local searchBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/AvatarExperienceSearch").Components.SearchBar

local function InventorySearchTopBarView(props)
	return React.createElement(view, {
		tag = "col align-y-center size-full padding-x-small"
	}, {
		SearchBar = React.createElement(searchBar, {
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
