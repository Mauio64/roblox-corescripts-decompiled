local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local AddAvatarDialogView = require(script.Parent.AddAvatarDialogView)
local useAddAvatarDialogViewModel = require(script.Parent.useAddAvatarDialogViewModel)

local function AddAvatarDialog(p)
	local v = useAddAvatarDialogViewModel(p)
	return React.createElement(AddAvatarDialogView, v)
end

return AddAvatarDialog
