local AppChat = script:FindFirstAncestor("AppChat")
local Telemetry = require(AppChat.Telemetry.Telemetry)
local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)

local namedCounterConfigurationAndFormat = DefaultTelemetryEvents.namedCounterConfigurationAndFormat

return {
	Rendered = Telemetry.new({
		name = "genericShareLinkCardRendered",
		description = "A v2 share link that chat has no dedicated card for rendered as the generic card.",
		lastUpdated = { 2026, 10, 22 },
		backendsList = { namedCounterConfigurationAndFormat("AppChat.ShareLink.GenericCard.Rendered", function(p)
				return { linkType = p.linkType, status = p.status }
			end) }
	}),
	Tapped = Telemetry.new({
		name = "genericShareLinkCardTapped",
		description = "The user tapped a generic share link card to open the link.",
		lastUpdated = { 2026, 10, 22 },
		backendsList = { namedCounterConfigurationAndFormat("AppChat.ShareLink.GenericCard.Tapped", function(p)
				return { linkType = p.linkType }
			end) }
	})
}
