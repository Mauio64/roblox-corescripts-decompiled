local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/UIBlox")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Localization").Hooks.useLocalization
local imageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useIsWideMode = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/SocialCommon/Hooks/useIsWideMode")
local UserSearchBar = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/SocialCommon/Components/UserSearchBar/UserSearchBar")

return function(p2)
	local v5 = useIsWideMode()
	local v6 = useLocalization({
		searchPlaceholderText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization"
	})

	local createElement = React.createElement

	local v8 = if v5 then UDim2.fromOffset(400, 48) else UDim2.new(1, 0, 0, 48)
	return createElement(
		imageSetButton,
		{
			BackgroundTransparency = 1,
			Size = v8,
			Position = UDim2.new(0, 0, 0, 0),
			[React.Event.Activated] = p2.onActivated
		},
		{
			SearchBar = React.createElement(UserSearchBar, {
				isDisabled = true,
				searchPlaceholderText = v6.searchPlaceholderText
			})
		}
	)
end
