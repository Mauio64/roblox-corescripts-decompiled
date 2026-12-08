local TelemetryService = game:GetService("TelemetryService")

local v = {
	eventName = "ExpChatWindowLayoutApplied",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 },
	description = "The chat window layout was picked, once on join and then each time a different rule is picked. customFields: layout (the rule name, or none).",
	links = ""
}

local v2 = {
	eventName = "ExpChatWindowLayoutFailed",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 },
	description = "Part of a layout rule threw: a matcher or isActive (the rule was skipped) or applyLayout (the chat fell back to the defaults), once per rule and stage per session. customFields: layout (the rule name), stage (match/isActive/applyLayout).",
	links = ""
}

local function logCounter(p, customFields) -- 2 equivalent calls inferred from this helper
	TelemetryService:LogCounter(p, { customFields = customFields }, 1)
end

local ChatWindowLayoutCounters = {}

function ChatWindowLayoutCounters.reportApplied(layout: string)
	logCounter(v, { layout = layout }) -- inferred equivalent call
end

function ChatWindowLayoutCounters.reportFailed(layout: string, stage: string)
	logCounter(v2, { layout = layout, stage = stage }) -- inferred equivalent call
end

return ChatWindowLayoutCounters
