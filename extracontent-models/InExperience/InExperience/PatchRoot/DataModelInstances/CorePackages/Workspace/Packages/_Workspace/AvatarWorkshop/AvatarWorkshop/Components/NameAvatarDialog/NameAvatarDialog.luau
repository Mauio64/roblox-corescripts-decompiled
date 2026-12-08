local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local NameAvatarDialogView = require(script.Parent.NameAvatarDialogView)
local useNameAvatarDialogViewModel = require(script.Parent.useNameAvatarDialogViewModel)

local function NameAvatarDialog(p)
	local v = useNameAvatarDialogViewModel(p)
	return React.createElement(NameAvatarDialogView, v)
end

return NameAvatarDialog
