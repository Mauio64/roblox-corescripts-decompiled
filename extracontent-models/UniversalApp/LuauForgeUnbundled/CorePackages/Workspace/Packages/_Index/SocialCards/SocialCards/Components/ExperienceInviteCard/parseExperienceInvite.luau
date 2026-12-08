require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local toId = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/toId")
local toNonEmptyString = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/toNonEmptyString")

local function parseExperienceInvite(data)
	local v5 = toId(data.universe_id)
	local v6 = toId(data.inviter_user_id)

	if v5 == nil or v6 == nil then
		return nil
	end

	return { universeId = v5, actorId = v6, shareLinkId = toNonEmptyString(data.share_link_id) }
end

return parseExperienceInvite
