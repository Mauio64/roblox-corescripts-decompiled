local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/React")

local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

local GuiService = game:GetService("GuiService")
local FFlagClaimSheetWaitForCampaignStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetWaitForCampaignStrings")
local FFlagTTOnboardingSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagTTOnboardingSheet")
local fFlagOnboardingSheetLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetLayout

local udim = UDim2.fromScale(0.344, 0.574)

local udim2 = UDim2.fromScale(0.626, 0.405)

local vector2 = Vector2.new(280, 158)

local function PlusHeroContent(props)
	local v5 = useTokens()
	local v6 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small

	local v7 = fFlagOnboardingSheetLayout or FFlagClaimSheetWaitForCampaignStrings and props.omitsMissingTitle == true

	local udim3 = UDim2.fromOffset(
		(v6 and 160 or 280) * v5.Config.UI.Scale,
		(v6 and 90 or 158) * v5.Config.UI.Scale
	)
	local accentPictogram = if FFlagTTOnboardingSheet then props.accentPictogram else nil
	local v8 = Vector2.zero

	local udim4 = UDim2.fromOffset(0, 0)
	local udim5 = UDim.new(0, 0)
	local v9, v10

	if accentPictogram then
		v8 = vector2 * v5.Config.UI.Scale

		if fFlagOnboardingSheetLayout and props.twoCardPictogramSize then
			v8 = props.twoCardPictogramSize * v5.Config.UI.Scale
		end

		v9 = v8.Y * 0.55
		udim4 = UDim2.fromOffset(v9, v9)
		udim5 = UDim.new(0, v9 * 0.044)
		v10 = 0.859375
	else
		v9 = 0
		v10 = 0
	end

	local createElement = React.createElement
	local v12 = {
		LayoutOrder = props.layoutOrder,
		tag = "col gap-xsmall size-full-0 auto-y"
	}
	local v14

	if props.pictogram then
		local createElement2 = React.createElement
		local v18

		if accentPictogram then
			local createElement3 = React.createElement
			local v20 = { Size = UDim2.fromOffset(v8.X, v8.Y) }
			local v21 = {
				AccentCard = React.createElement(view, {
					tag = "anchor-center-center",
					Position = udim2,
					Size = udim4,
					Rotation = 15,
					cornerRadius = udim5,
					stroke = {
						Color = v5.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v9 * 0.012
					},
					ZIndex = 1
				}, {
					Accent = React.createElement(image, {
						Image = accentPictogram.assetId,
						imageStyle = v5.Color.Content.Emphasis,
						ScaleType = Enum.ScaleType.Fit,
						tag = "position-center-center anchor-center-center",
						Size = UDim2.fromScale(0.8, 0.8)
					})
				}),
				PrimaryFill = 0,
				Primary = 0
			}

			local v22 = if not fFlagOnboardingSheetLayout then React.createElement(view, {
				tag = "anchor-center-center bg-surface-100",
				Position = udim,
				Size = udim4,
				Rotation = -15,
				cornerRadius = udim5,
				ZIndex = 2
			}) else nil
			v21.PrimaryFill = v22
			local v23

			if fFlagOnboardingSheetLayout then
				v23 = React.createElement(view, {
					tag = "anchor-center-center bg-surface-100",
					Position = udim,
					Size = udim4,
					Rotation = -15,
					cornerRadius = udim5,
					stroke = {
						Color = v5.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v9 * 0.012
					},
					ZIndex = 2
				}, {
					Glyph = React.createElement(image, {
						Image = props.pictogram.assetId,
						imageRect = {
							offset = Vector2.new(360, 150),
							size = Vector2.new(240, 240)
						},
						imageStyle = v5.Color.Content.Emphasis,
						ScaleType = Enum.ScaleType.Fit,
						tag = "position-center-center anchor-center-center",
						Size = UDim2.fromScale(25 / 36, 25 / 36)
					})
				})
			else
				v23 = React.createElement(image, {
					Image = props.pictogram.assetId,
					imageStyle = v5.Color.Content.Emphasis,
					ScaleType = Enum.ScaleType.Fit,
					tag = "anchor-center-center",
					Position = udim,
					Size = UDim2.fromScale(v10, v10),
					ZIndex = 3
				})
			end

			v21.Primary = v23
			v18 = createElement3(view, v20, v21)
		else
			v18 = React.createElement(image, {
				Image = props.pictogram.assetId,
				imageStyle = v5.Color.Content.Emphasis,
				ScaleType = Enum.ScaleType.Fit,
				Size = udim3
			})
		end

		v14 = createElement2(view, {
			LayoutOrder = 1,
			tag = "align-x-center size-full-0 auto-y"
		}, {
			PictogramImage = v18
		})
	end

	local v15 = if props.title or not v7 then React.createElement(text, {
		LayoutOrder = 2,
		Text = props.title,
		tag = {
			["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = v6,
			["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not v6
		},
		RichText = props.titleRichText
	}) else nil

	local v16 = if props.subtitle then React.createElement(text, {
		LayoutOrder = 3,
		Text = props.subtitle,
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
	}) else nil
	return createElement(view, v12, {
		HeroPictogram = v14,
		HeroTitle = v15,
		HeroSubtitle = v16
	})
end

return PlusHeroContent
