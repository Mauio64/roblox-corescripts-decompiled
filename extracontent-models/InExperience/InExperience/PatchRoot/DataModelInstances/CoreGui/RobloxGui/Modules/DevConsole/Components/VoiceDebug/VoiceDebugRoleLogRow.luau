local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Constants = require(script.Parent.Parent.Parent.Constants)

local function VoiceDebugRoleLogRow(props)
	if ShouldShowVoiceDebugRoleViews() then
		return Roact.createElement("TextLabel", {
			Text = props.text,
			Size = UDim2.new(1, 0, 1, 0),
			LayoutOrder = props.layoutOrder,
			Font = Constants.Font.MainWindow,
			TextSize = Constants.DefaultFontSize.MainWindow,
			TextColor3 = props.textColor or Constants.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			BackgroundTransparency = 1
		})
	end

	return nil
end

return VoiceDebugRoleLogRow
