local parent = script.Parent.Parent.Parent
local SharedFlags = require(parent.SharedFlags)

return game:DefineFastFlag("PYMKViewProfileAfterAccept", false)
	and (SharedFlags.FFlagUserListCtaIntegrationEnabled or SharedFlags.FFlagFriendsPageViewBtnEnabled)
