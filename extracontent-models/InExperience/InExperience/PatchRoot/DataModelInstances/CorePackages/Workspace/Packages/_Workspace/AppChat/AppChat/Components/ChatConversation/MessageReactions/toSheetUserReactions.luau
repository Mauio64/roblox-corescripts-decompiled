local parent = script:FindFirstAncestor("AppChat").Parent

require(parent.AppChatNetworking)
local Reactions = require(parent.Reactions)
require(parent.ReactionsUserList)

local function toSheetUserReactions(items, p, callback)
	local v = {}

	for _, item in items do
		local v2 = callback(item.emote_id)

		if v2 == nil then
			continue
		end

		local v3 = v[v2] or {}
		v[v2] = v3
		local reactions_page = item.reactions_page

		if reactions_page ~= nil then
			table.move(reactions_page.reactors, 1, #reactions_page.reactors, #v3 + 1, v3)
		end
	end

	local sheetUserReactions = {}

	for _, reaction in Reactions.Utils.getTopReactions(p, 1e999).reactions do
		local v2 = v[reaction] or {}

		for i = #v2, 1, -1 do
			table.insert(sheetUserReactions, {
				userId = tostring(v2[i].user_id),
				reactionType = reaction
			})
		end
	end

	return sheetUserReactions
end

return toSheetUserReactions
