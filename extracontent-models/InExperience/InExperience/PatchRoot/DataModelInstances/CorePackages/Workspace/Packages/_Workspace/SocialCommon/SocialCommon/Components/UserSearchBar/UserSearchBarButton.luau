local SocialCommon = script:FindFirstAncestor("SocialCommon")
local parent = SocialCommon.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Localization = require(parent.Localization)

local useLocalization = Localization.Hooks.useLocalization
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useIsWideMode = require(SocialCommon.Hooks.useIsWideMode)
local UserSearchBar = require(SocialCommon.Components.UserSearchBar.UserSearchBar)

return function(p)
	local v = useIsWideMode()
	local v2 = useLocalization({
		searchPlaceholderText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization"
	})

	local createElement = React.createElement
	local size

	if v then
		size = UDim2.fromOffset(400, 48)
	else
		size = UDim2.new(1, 0, 0, 48)
	end

	return createElement(
		ImageSetButton,
		{
			BackgroundTransparency = 1,
			Size = size,
			Position = UDim2.new(0, 0, 0, 0),
			[React.Event.Activated] = p.onActivated
		},
		{
			SearchBar = React.createElement(UserSearchBar, {
				isDisabled = true,
				searchPlaceholderText = v2.searchPlaceholderText
			})
		}
	)
end
