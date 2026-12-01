require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local Reactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Reactions")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactionsUserList")

local function toSheetUserReactions(items, p2, callback)
	local v5 = {}

	for k, item in items do
		local v6 = callback(item.emote_id)

		if v6 == nil then
			continue
		end

		local v7 = v5[v6] or {}
		v5[v6] = v7
		local reactions_page = item.reactions_page

		if reactions_page ~= nil then
			table.move(reactions_page.reactors, 1, #reactions_page.reactors, #v7 + 1, v7)
		end
	end

	local sheetUserReactions = {}

	for k, reaction in Reactions.Utils.getTopReactions(p2, 1e999).reactions do
		local v6 = v5[reaction] or {}

		for i = #v6, 1, -1 do
			table.insert(sheetUserReactions, {
				userId = tostring(v6[i].user_id),
				reactionType = reaction
			})
		end
	end

	return sheetUserReactions
end

return toSheetUserReactions
