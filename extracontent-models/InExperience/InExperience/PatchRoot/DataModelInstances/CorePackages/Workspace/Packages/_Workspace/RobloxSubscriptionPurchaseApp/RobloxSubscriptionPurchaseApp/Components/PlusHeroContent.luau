local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local parent = RobloxSubscriptionPurchaseApp.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

local GuiService = game:GetService("GuiService")
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local SharedFlags = require(parent.SharedFlags)
local FFlagOnboardingSheetLayout = SharedFlags.FFlagOnboardingSheetLayout

local udim = UDim2.fromScale(0.344, 0.574)

local udim2 = UDim2.fromScale(0.626, 0.405)

local vector2 = Vector2.new(280, 158)

local function PlusHeroContent(props)
	local v = useTokens()
	local v2 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small

	local v3 = FFlagOnboardingSheetLayout or FFlagClaimSheetWaitForCampaignStrings and props.omitsMissingTitle == true

	local udim3 = UDim2.fromOffset((v2 and 160 or 280) * v.Config.UI.Scale, (v2 and 90 or 158) * v.Config.UI.Scale)
	local accentPictogram

	if FFlagTTOnboardingSheet then
		accentPictogram = props.accentPictogram
	end

	local v4 = Vector2.zero

	local udim4 = UDim2.fromOffset(0, 0)
	local udim5 = UDim.new(0, 0)
	local v5, v6

	if accentPictogram then
		v4 = vector2 * v.Config.UI.Scale

		if FFlagOnboardingSheetLayout and props.twoCardPictogramSize then
			v4 = props.twoCardPictogramSize * v.Config.UI.Scale
		end

		v5 = v4.Y * 0.55
		udim4 = UDim2.fromOffset(v5, v5)
		udim5 = UDim.new(0, v5 * 0.044)
		v6 = 0.859375
	else
		v5 = 0
		v6 = 0
	end

	local createElement = React.createElement
	local v7 = { LayoutOrder = props.layoutOrder, tag = "col gap-xsmall size-full-0 auto-y" }
	local heroPictogram

	if props.pictogram then
		local createElement2 = React.createElement
		local pictogramImage

		if accentPictogram then
			local createElement3 = React.createElement
			local v8 = { Size = UDim2.fromOffset(v4.X, v4.Y) }
			local v9 = {
				AccentCard = React.createElement(View, {
					tag = "anchor-center-center",
					Position = udim2,
					Size = udim4,
					Rotation = 15,
					cornerRadius = udim5,
					stroke = {
						Color = v.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v5 * 0.012
					},
					ZIndex = 1
				}, {
					Accent = React.createElement(Image, {
						Image = accentPictogram.assetId,
						imageStyle = v.Color.Content.Emphasis,
						ScaleType = Enum.ScaleType.Fit,
						tag = "position-center-center anchor-center-center",
						Size = UDim2.fromScale(0.8, 0.8)
					})
				}),
				PrimaryFill = 0,
				Primary = 0
			}
			local primaryFill

			if not FFlagOnboardingSheetLayout then
				primaryFill = React.createElement(View, {
					tag = "anchor-center-center bg-surface-100",
					Position = udim,
					Size = udim4,
					Rotation = -15,
					cornerRadius = udim5,
					ZIndex = 2
				})
			end

			v9.PrimaryFill = primaryFill
			local primary

			if FFlagOnboardingSheetLayout then
				primary = React.createElement(View, {
					tag = "anchor-center-center bg-surface-100",
					Position = udim,
					Size = udim4,
					Rotation = -15,
					cornerRadius = udim5,
					stroke = {
						Color = v.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v5 * 0.012
					},
					ZIndex = 2
				}, {
					Glyph = React.createElement(Image, {
						Image = props.pictogram.assetId,
						imageRect = { offset = Vector2.new(360, 150), size = Vector2.new(240, 240) },
						imageStyle = v.Color.Content.Emphasis,
						ScaleType = Enum.ScaleType.Fit,
						tag = "position-center-center anchor-center-center",
						Size = UDim2.fromScale(25 / 36, 25 / 36)
					})
				})
			else
				primary = React.createElement(Image, {
					Image = props.pictogram.assetId,
					imageStyle = v.Color.Content.Emphasis,
					ScaleType = Enum.ScaleType.Fit,
					tag = "anchor-center-center",
					Position = udim,
					Size = UDim2.fromScale(v6, v6),
					ZIndex = 3
				})
			end

			v9.Primary = primary
			pictogramImage = createElement3(View, v8, v9)
		else
			pictogramImage = React.createElement(Image, {
				Image = props.pictogram.assetId,
				imageStyle = v.Color.Content.Emphasis,
				ScaleType = Enum.ScaleType.Fit,
				Size = udim3
			})
		end

		heroPictogram = createElement2(View, {
			LayoutOrder = 1,
			tag = "align-x-center size-full-0 auto-y"
		}, {
			PictogramImage = pictogramImage
		})
	end

	local heroTitle

	if props.title or not v3 then
		heroTitle = React.createElement(Text, {
			LayoutOrder = 2,
			Text = props.title,
			tag = {
				["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = v2,
				["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not v2
			},
			RichText = props.titleRichText
		})
	end

	local heroSubtitle

	if props.subtitle then
		heroSubtitle = React.createElement(Text, {
			LayoutOrder = 3,
			Text = props.subtitle,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
		})
	end

	return createElement(View, v7, {
		HeroPictogram = heroPictogram,
		HeroTitle = heroTitle,
		HeroSubtitle = heroSubtitle
	})
end

return PlusHeroContent
