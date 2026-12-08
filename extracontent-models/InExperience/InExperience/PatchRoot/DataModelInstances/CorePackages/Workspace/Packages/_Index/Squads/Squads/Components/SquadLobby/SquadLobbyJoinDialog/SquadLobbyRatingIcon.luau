local parent = script:FindFirstAncestor("Squads").Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local useTokens = Foundation.Hooks.useTokens

local function SquadLobbyRatingIcon(props)
	local v = 52 * useTokens().Config.UI.Scale

	return React.createElement(Foundation.Image, {
		Image = props.image,
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.fromOffset(math.round(v * props.aspectRatio), (math.round(v))),
		testId = props.testId
	})
end

return SquadLobbyRatingIcon
