local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/UIBlox")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Foundation")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Localization").Hooks.useLocalization
local useCurrentCamera = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/RobloxAppHooks").useCurrentCamera

local BugReporterInExpBackdrop = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterInExpBackdrop")

local buttonType = UIBlox.App.Button.Enum.ButtonType
local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useStyle = UIBlox.Core.Style.useStyle
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function BugReporterInExpResultModal(p2)
	local tokens = useStyle().Tokens
	local v5 = useCurrentCamera()
	local v6 = useLocalization({
		title = "Feature.InAppBugReporting.Message.Title",
		success = "Feature.InAppBugReporting.Message.ToastSuccess",
		failure = "Feature.InAppBugReporting.Message.ToastFailure",
		ok = "CommonUI.Controls.Action.OK"
	})

	local size_600 = tokens.Size.Size_600

	local createElement = React.createElement
	local createElement2 = React.createElement
	local v11 = {
		title = v6.title,
		screenSize = Vector2.new(math.floor(v5.ViewportSize.X), (math.floor(v5.ViewportSize.Y))),
		buttonStackProps = {
			buttons = {
				{
					buttonType = buttonType.PrimaryContextual,
					props = { onActivated = p2.onClose, text = v6.ok }
				}
			}
		},
		onCloseClicked = p2.onClose,
		marginSize = 0
	}

	local createElement3 = React.createElement
	local v14 = {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		FontFace = normalizeFontFace(tokens.Typography.BodyLarge.Font),
		TextSize = tokens.Typography.BodyLarge.FontSize,
		TextColor3 = tokens.Color.Content.Emphasis.Color3,
		TextTransparency = tokens.Color.Content.Emphasis.Transparency,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = 0
	}
	local v15 = if p2.succeeded then v6.success else v6.failure
	v14.Text = v15
	return createElement(BugReporterInExpBackdrop, nil, {
		Modal = createElement2(partialPageModal, v11, {
			Message = createElement3("TextLabel", v14, {
				Padding = React.createElement("UIPadding", {
					PaddingTop = UDim.new(0, size_600),
					PaddingBottom = UDim.new(0, size_600),
					PaddingLeft = UDim.new(0, size_600),
					PaddingRight = UDim.new(0, size_600)
				})
			})
		})
	})
end

return BugReporterInExpResultModal
