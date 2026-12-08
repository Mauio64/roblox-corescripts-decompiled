local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local Constants = require(script.Parent.Parent.Parent.Constants)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local v = {
	[VoiceDebugViewerRole.Player] = VoiceDebugRoleConstants.Text.RoleSwitcherPlayer,
	[VoiceDebugViewerRole.Creator] = VoiceDebugRoleConstants.Text.RoleSwitcherCreator,
	[VoiceDebugViewerRole.Builder] = VoiceDebugRoleConstants.Text.RoleSwitcherBuilder
}

local function Segment(permittedRole, flag: boolean, k: number, fn)
	local createElement = Roact.createElement
	local v2 = {}
	v2.Text = v[permittedRole] or permittedRole
	v2.AutomaticSize = Enum.AutomaticSize.X
	v2.Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT)
	v2.LayoutOrder = k
	v2.Font = Constants.Font.MainWindow
	v2.TextSize = Constants.DefaultFontSize.MainWindow + VoiceDebugRoleConstants.ROLE_SWITCHER_TEXT_SIZE_DELTA
	local textColor

	if flag then
		textColor = Constants.Color.Text
	else
		textColor = Constants.Color.BorderGray
	end

	v2.TextColor3 = textColor
	v2.BackgroundTransparency = 1
	v2.AutoButtonColor = false
	v2[Roact.Event.Activated] = fn
	local v3 = {
		Padding = Roact.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X),
			PaddingRight = UDim.new(0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X)
		}),
		Underline = 0
	}
	local underline

	if flag then
		underline = Roact.createElement("Frame", {
			AnchorPoint = Vector2.new(VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 1),
			Position = UDim2.new(VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 0, 1, 0),
			Size = UDim2.new(
				1,
				-VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_INSET,
				0,
				VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_HEIGHT
			),
			BackgroundColor3 = Constants.Color.SelectedBlue,
			BorderSizePixel = 0
		})
	end

	v3.Underline = underline
	return createElement("TextButton", v2, v3)
end

local function VoiceDebugRoleSwitcher(props)
	if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return nil
	end

	local permittedRoles = VoiceDebugViewerRole.permittedRoles(props.tabRole)

	if #permittedRoles < VoiceDebugRoleConstants.MIN_SWITCHABLE_ROLES then
		return nil
	end

	local v2 = {
		UIListLayout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	for k, permittedRole in permittedRoles do
		local v3 = props.selectedRole == permittedRole
		v2[permittedRole] = Segment(permittedRole, v3, k, function()
			if not v3 then
				props.onRoleSelected(permittedRole)
			end
		end)
	end

	return Roact.createElement(
		"Frame",
		{
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT),
			BackgroundTransparency = 1,
			LayoutOrder = props.layoutOrder
		},
		v2
	)
end

return VoiceDebugRoleSwitcher
