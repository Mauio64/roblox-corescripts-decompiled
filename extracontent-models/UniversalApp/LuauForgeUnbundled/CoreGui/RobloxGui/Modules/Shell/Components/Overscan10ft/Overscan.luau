local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local buttonStack = UIBlox.App.Button.ButtonStack
local buttonType = UIBlox.App.Button.Enum.ButtonType
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens
local useStyle = UIBlox.Core.Style.useStyle

local GlobalSettings = require("@game/CoreGui/RobloxGui/Modules/Shell/GlobalSettings")
local LocalizedStrings = require("@game/CoreGui/RobloxGui/Modules/Shell/LocalizedStrings")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation

local ControllerHint = require("@game/CoreGui/RobloxGui/Modules/Shell/Components/Overscan/ControllerHint")
local Edges = require("@game/CoreGui/RobloxGui/Modules/Shell/Components/Overscan10ft/Edges")

local function Overscan(props)
	local v5 = useNavigation()

	local onUnmount = props.onUnmount or v5.goBack

	local v6 = useLocalization({
		accept = "CommonUI.Controls.Action.Accept",
		cancel = "CommonUI.Controls.Action.Cancel"
	})

	local v7 = useDesignTokens(function(p2)
		return { buttonHeight = p2.Size.Size_1200, marginBetween = p2.Size.Size_300 }
	end)

	local v8 = useStyle()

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
			{ React.createElement(buttonStack, {
					buttonHeight = v7.buttonHeight,
					marginBetween = v7.marginBetween,
					forcedFillDirection = Enum.FillDirection.Horizontal,
					buttons = {
						{
							buttonType = buttonType.Secondary,
							props = {
								text = v6.cancel,
								fontStyle = v8.Font.Header1,
								onActivated = onUnmount
							}
						},
						{
							buttonType = buttonType.PrimarySystem,
							props = {
								text = v6.accept,
								fontStyle = v8.Font.Header1,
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
		EdgeSelector = React.createElement(Edges, {
			onSetEdges = onUnmount,
			ref = ref
		})
	})
end

return Overscan
