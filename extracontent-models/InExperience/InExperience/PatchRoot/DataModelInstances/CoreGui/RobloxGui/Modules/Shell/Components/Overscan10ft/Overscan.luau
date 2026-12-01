local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Modules = CoreGui.RobloxGui.Modules

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Style = require(CorePackages.Workspace.Packages.Style)
local useDesignTokens = Style.useDesignTokens
local useStyle = UIBlox.Core.Style.useStyle

local GlobalSettings = require(Modules.Shell.GlobalSettings)
local LocalizedStrings = require(Modules.Shell.LocalizedStrings)
local Localization = require(CorePackages.Workspace.Packages.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Navigation = require(CorePackages.Workspace.Packages.Navigation)
local useNavigation = Navigation.useNavigation

local ControllerHint = require(Modules.Shell.Components.Overscan.ControllerHint)
local Edges = require(script.Parent.Edges)

local function Overscan(props)
	local v = useNavigation()

	local onUnmount = props.onUnmount or v.goBack

	local v2 = useLocalization({
		accept = "CommonUI.Controls.Action.Accept",
		cancel = "CommonUI.Controls.Action.Cancel"
	})

	local v3 = useDesignTokens(function(p)
		return { buttonHeight = p.Size.Size_1200, marginBetween = p.Size.Size_300 }
	end)

	local v4 = useStyle()

	local ref = React.useRef(nil)

	return React.createElement("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 1,
		BackgroundTransparency = props.BackgroundTransparency,
		BackgroundColor3 = Color3.new(1 / 85, 1 / 85, 1 / 85)
	}, {
		React.createElement("ImageLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BackgroundColor3 = Color3.new(1 / 85, 1 / 85, 1 / 85),
			BorderSizePixel = 1,
			Visible = props.ImageVisible,
			Image = "rbxasset://textures/ui/Shell/ScreenAdjustment/Background.png"
		}),
		Title = React.createElement("TextLabel", {
			Position = UDim2.new(0, 230, 0, 205),
			BackgroundTransparency = 1,
			FontFace = normalizeFontFace(GlobalSettings.LightFont),
			FontSize = GlobalSettings.HeaderSize,
			TextColor3 = GlobalSettings.WhiteTextColor,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = LocalizedStrings:LocStringUA("Xbox.Old.ScreenSizeWord")
		}),
		Prompt = React.createElement("TextLabel", {
			Position = UDim2.new(0, 230, 0, 243),
			BackgroundTransparency = 1,
			FontFace = normalizeFontFace(GlobalSettings.RegularFont),
			FontSize = GlobalSettings.ButtonSize,
			TextColor3 = GlobalSettings.WhiteTextColor,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = LocalizedStrings:LocStringUA("Xbox.Old.ResizeScreenPrompt")
		}),
		Controller = React.createElement(ControllerHint),
		Actions = React.createElement(
			"Frame",
			{
				Size = UDim2.fromScale(0.4, 0),
				AnchorPoint = Vector2.new(0.5, 1),
				Position = UDim2.new(0.5, 0, 1, -201)
			},
			{ React.createElement(ButtonStack, {
					buttonHeight = v3.buttonHeight,
					marginBetween = v3.marginBetween,
					forcedFillDirection = Enum.FillDirection.Horizontal,
					buttons = {
						{
							buttonType = ButtonType.Secondary,
							props = {
								text = v2.cancel,
								fontStyle = v4.Font.Header1,
								onActivated = onUnmount
							}
						},
						{
							buttonType = ButtonType.PrimarySystem,
							props = {
								text = v2.accept,
								fontStyle = v4.Font.Header1,
								onActivated = function()
									if ref.current then
										ref.current.onAccept()
									end
								end
							}
						}
					}
				}) }
		),
		EdgeSelector = React.createElement(Edges, { onSetEdges = onUnmount, ref = ref })
	})
end

return Overscan
