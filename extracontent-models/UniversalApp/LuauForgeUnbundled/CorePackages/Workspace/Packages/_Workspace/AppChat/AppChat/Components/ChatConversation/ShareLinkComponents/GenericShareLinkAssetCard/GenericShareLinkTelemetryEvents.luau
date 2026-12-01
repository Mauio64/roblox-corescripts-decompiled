local Telemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Telemetry")
local namedCounterConfigurationAndFormat = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/DefaultTelemetryEvents").namedCounterConfigurationAndFormat

return {
	Rendered = Telemetry.new({
		name = "genericShareLinkCardRendered",
		description = "A v2 share link that chat has no dedicated card for rendered as the generic card.",
		lastUpdated = { 2026, 10, 22 },
		backendsList = { namedCounterConfigurationAndFormat(
				"AppChat.ShareLink.GenericCard.Rendered",
				function(p2)
					return { linkType = p2.linkType, status = p2.status }
				end
			) }
	}),
	Tapped = Telemetry.new({
		name = "genericShareLinkCardTapped",
		description = "The user tapped a generic share link card to open the link.",
		lastUpdated = { 2026, 10, 22 },
		backendsList = { namedCounterConfigurationAndFormat(
				"AppChat.ShareLink.GenericCard.Tapped",
				function(p2)
					return { linkType = p2.linkType }
				end
			) }
	})
}
