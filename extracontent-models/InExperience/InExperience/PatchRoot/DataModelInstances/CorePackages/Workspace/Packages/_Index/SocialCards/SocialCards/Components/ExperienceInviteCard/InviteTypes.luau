local parent = script:FindFirstAncestor("SocialCards").Parent

require(parent.React)

return {
	InviteCardStatus = table.freeze({
		Loading = "Loading",
		Ready = "Ready",
		Unavailable = "Unavailable"
	})
}
