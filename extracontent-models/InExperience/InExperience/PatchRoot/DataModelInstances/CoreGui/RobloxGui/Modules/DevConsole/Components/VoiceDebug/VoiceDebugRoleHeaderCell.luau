local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Constants = require(script.Parent.Parent.Parent.Constants)

local function VoiceDebugRoleHeaderCell(props)
	if ShouldShowVoiceDebugRoleViews() then
		return Roact.createElement("TextLabel", {
			Text = string.upper(props.text),
			Size = props.size,
			Position = props.pos,
			Font = Constants.Font.MainWindowHeader,
			TextSize = Constants.DefaultFontSize.MainWindowHeader,
			TextColor3 = Constants.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1
		})
	end

	return nil
end

return VoiceDebugRoleHeaderCell
