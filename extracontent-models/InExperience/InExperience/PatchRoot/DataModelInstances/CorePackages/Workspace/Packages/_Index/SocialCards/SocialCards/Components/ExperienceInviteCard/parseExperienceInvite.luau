require(script.Parent.InviteTypes)
local toId = require(script.Parent.toId)
local toNonEmptyString = require(script.Parent.toNonEmptyString)

local function parseExperienceInvite(data)
	local universeId = toId(data.universe_id)
	local actorId = toId(data.inviter_user_id)

	if universeId == nil or actorId == nil then
		return nil
	end

	return {
		universeId = universeId,
		actorId = actorId,
		shareLinkId = toNonEmptyString(data.share_link_id)
	}
end

return parseExperienceInvite
