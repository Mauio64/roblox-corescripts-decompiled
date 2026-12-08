local HttpService = game:GetService("HttpService")

local CHAT_PLATFORM_BASE_URL = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/AppChatNetworking/url/CHAT_PLATFORM_BASE_URL")
local default = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/AppChatNetworking/url/HttpRequest").default
local object = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/LuauPolyfill").Object
local getFFlagEnableSocialCards = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/SharedFlags").GetFFlagEnableSocialCards
local fFlagAppChatEnableReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/SharedFlags").FFlagAppChatEnableReactions

local v5 = {
	include_participants = true,
	include_user_data = true,
	include_messages = true
}

return function(p2, p3, options)
	local v7 = object.assign({}, v5, options or {})

	local v9 = {
		ids = { p3 },
		include_participants = v7.include_participants,
		include_user_data = v7.include_user_data,
		include_messages = v7.include_messages,
		check_for_group_up = 0,
		include_cards = 0
	}
	local v10 = if fFlagAppChatEnableReactions then v7.check_for_group_up else nil
	v9.check_for_group_up = v10

	v9.include_cards = getFFlagEnableSocialCards() and true or false
	local jsonEncode = HttpService:JSONEncode(v9)

	return (p2 or default)(`{module}/v1/get-conversations`, "POST", {
		postBody = jsonEncode
	})
end
