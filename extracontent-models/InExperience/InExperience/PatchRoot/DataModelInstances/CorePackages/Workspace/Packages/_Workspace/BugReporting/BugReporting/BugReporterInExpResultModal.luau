local parent = script:FindFirstAncestor("BugReporting").Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useCurrentCamera = RobloxAppHooks.useCurrentCamera

local BugReporterInExpBackdrop = require(script.Parent.BugReporterInExpBackdrop)

local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useStyle = UIBlox.Core.Style.useStyle
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function BugReporterInExpResultModal(p)
	local tokens = useStyle().Tokens
	local v = useCurrentCamera()
	local v2 = useLocalization({
		title = "Feature.InAppBugReporting.Message.Title",
		success = "Feature.InAppBugReporting.Message.ToastSuccess",
		failure = "Feature.InAppBugReporting.Message.ToastFailure",
		ok = "CommonUI.Controls.Action.OK"
	})

	local size_600 = tokens.Size.Size_600

	local createElement = React.createElement
	local createElement2 = React.createElement
	local v3 = {
		title = v2.title,
		screenSize = Vector2.new(math.floor(v.ViewportSize.X), (math.floor(v.ViewportSize.Y))),
		buttonStackProps = {
			buttons = {
				{
					buttonType = ButtonType.PrimaryContextual,
					props = { onActivated = p.onClose, text = v2.ok }
				}
			}
		},
		onCloseClicked = p.onClose,
		marginSize = 0
	}

	local createElement3 = React.createElement
	local v4 = {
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
	local text = if p.succeeded then v2.success else v2.failure
	v4.Text = text
	return createElement(BugReporterInExpBackdrop, nil, {
		Modal = createElement2(PartialPageModal, v3, {
			Message = createElement3("TextLabel", v4, {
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
