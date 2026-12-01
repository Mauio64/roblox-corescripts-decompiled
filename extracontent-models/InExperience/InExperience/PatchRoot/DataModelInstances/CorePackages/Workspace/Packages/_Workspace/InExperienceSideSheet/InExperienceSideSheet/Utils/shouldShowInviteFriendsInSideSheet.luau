local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")

local Constants = require(InExperienceSideSheet.Common.Constants)

local InviteFriends = Constants.IntegrationIds.InviteFriends

return function(p: string, flag: boolean, flag2: boolean): boolean
	return p ~= InviteFriends or not (flag and flag2)
end
