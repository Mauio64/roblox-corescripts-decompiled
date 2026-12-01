local parent = script:FindFirstAncestor("ExpChat").Parent

local TelemetryService = game:GetService("TelemetryService")

local FriendsChatTabName = require(parent.FriendsChat.FriendsChatTabName)

local v = {
	eventName = "ExpChatStickyTabStarted",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 12 },
	description = "The sticky tab observer started, once per join. customFields: tab (the saved tab's category, or none), has_restorable_tab.",
	links = ""
}

local v2 = {
	eventName = "ExpChatStickyTabRestored",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 12 },
	description = "The pending sticky tab was resolved. customFields: tab, outcome (switched/already_on_tab/other_tab_pinned/too_late/developer_default/tab_removed).",
	links = ""
}

local function getTabCategory(value: string): string -- 2 equivalent calls inferred from this helper
	if value == "RBXGeneral" then
		return "general"
	elseif value == "RBXGlobal" then
		return "global"
	end

	if value == FriendsChatTabName then
		return "friends"
	end

	if string.sub(value, 1, 7) == "RBXTeam" then
		return "team"
	end

	if string.sub(value, 1, 11) == "RBXWhisper:" then
		return "whisper"
	end

	if string.sub(value, 1, 3) == "RBX" then
		return "other"
	end

	return "developer"
end

local function logCounter(p, customFields) -- 2 equivalent calls inferred from this helper
	TelemetryService:LogCounter(p, { customFields = customFields }, 1)
end

local StickyTabCounters = {}
StickyTabCounters.getTabCategory = getTabCategory

function StickyTabCounters.reportStarted(value: string?, flag: boolean)
	logCounter(v, { -- inferred equivalent call
		tab = value and getTabCategory(value) or "none", -- inferred equivalent call
		has_restorable_tab = tostring(flag)
	})
end

function StickyTabCounters.reportRestored(value: string, outcome: string)
	logCounter(v2, { tab = getTabCategory(value), outcome = outcome }) -- inferred equivalent call
end

return StickyTabCounters
