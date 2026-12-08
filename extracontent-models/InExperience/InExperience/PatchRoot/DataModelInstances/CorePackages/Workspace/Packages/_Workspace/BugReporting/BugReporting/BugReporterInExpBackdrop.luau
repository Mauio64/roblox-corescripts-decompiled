local parent = script:FindFirstAncestor("BugReporting").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local useTokens = Foundation.Hooks.useTokens

local function BugReporterInExpBackdrop(p)
	local v = useTokens()

	return React.createElement("Frame", {
		BackgroundColor3 = v.Color.Common.Backdrop.Color3,
		BackgroundTransparency = v.Color.Common.Backdrop.Transparency,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		Selectable = false,
		Active = true
	}, p.children)
end

return BugReporterInExpBackdrop
