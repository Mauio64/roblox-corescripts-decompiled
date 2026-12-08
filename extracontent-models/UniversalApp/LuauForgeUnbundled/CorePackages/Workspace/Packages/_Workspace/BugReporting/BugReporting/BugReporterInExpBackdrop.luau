local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")

local useTokens = Foundation.Hooks.useTokens

local function BugReporterInExpBackdrop(p2)
	local v5 = useTokens()

	return React.createElement("Frame", {
		BackgroundColor3 = v5.Color.Common.Backdrop.Color3,
		BackgroundTransparency = v5.Color.Common.Backdrop.Transparency,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		Selectable = false,
		Active = true
	}, p2.children)
end

return BugReporterInExpBackdrop
