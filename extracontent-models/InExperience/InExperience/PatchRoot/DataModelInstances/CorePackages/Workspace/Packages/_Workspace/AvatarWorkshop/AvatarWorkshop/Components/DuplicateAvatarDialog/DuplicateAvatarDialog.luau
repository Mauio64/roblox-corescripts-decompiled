local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local DuplicateAvatarDialogView = require(script.Parent.DuplicateAvatarDialogView)
local useDuplicateAvatarDialogViewModel = require(script.Parent.useDuplicateAvatarDialogViewModel)

local function DuplicateAvatarDialog(p)
	local v = useDuplicateAvatarDialogViewModel(p)
	return React.createElement(DuplicateAvatarDialogView, v)
end

return DuplicateAvatarDialog
