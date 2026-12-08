local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/Foundation")

local useTokens = Foundation.Hooks.useTokens

local function SquadLobbyRatingIcon(props)
	local v5 = 52 * useTokens().Config.UI.Scale

	return React.createElement(Foundation.Image, {
		Image = props.image,
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.fromOffset(math.round(v5 * props.aspectRatio), (math.round(v5))),
		testId = props.testId
	})
end

return SquadLobbyRatingIcon
