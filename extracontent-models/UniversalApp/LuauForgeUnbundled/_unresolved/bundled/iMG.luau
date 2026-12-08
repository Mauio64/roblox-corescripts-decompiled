require("@luauforge/bundled/iMH")

local frozen = table.freeze({
	Join = "GROUP_HEADER_ACTION_JOIN",
	CancelJoinRequest = "GROUP_HEADER_ACTION_CANCEL_JOIN_REQUEST",
	Configure = "GROUP_HEADER_ACTION_CONFIGURE",
	Share = "GROUP_HEADER_ACTION_SHARE",
	MakePrimary = "GROUP_HEADER_ACTION_MAKE_PRIMARY",
	RemovePrimary = "GROUP_HEADER_ACTION_REMOVE_PRIMARY",
	Leave = "GROUP_HEADER_ACTION_LEAVE",
	ClaimOwnership = "GROUP_HEADER_ACTION_CLAIM_OWNERSHIP",
	TransferGroup = "GROUP_HEADER_ACTION_TRANSFER_GROUP",
	Deactivate = "GROUP_HEADER_ACTION_DEACTIVATE",
	Report = "GROUP_HEADER_ACTION_REPORT"
})

local frozen2 = table.freeze({
	Active = "Active",
	Locked = "Locked",
	Deactivated = "Deactivated",
	Restricted = "Restricted"
})

return {
	Actions = frozen,
	States = frozen2,
	toState = function(p2)
		if p2 == "GROUP_ACCESS_STATE_LOCKED" then
			return frozen2.Locked
		elseif p2 == "GROUP_ACCESS_STATE_DEACTIVATED" then
			return frozen2.Deactivated
		elseif p2 == "GROUP_ACCESS_STATE_RESTRICTED" then
			return frozen2.Restricted
		end

		return frozen2.Active
	end,
	isBusinessProfile = function(p2): boolean
		return p2 ~= "GROUP_DISCOVERY_TYPE_COMMUNITY"
	end
}
