local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local function TimespentAuditPage()
	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1
	})
end

return TimespentAuditPage
