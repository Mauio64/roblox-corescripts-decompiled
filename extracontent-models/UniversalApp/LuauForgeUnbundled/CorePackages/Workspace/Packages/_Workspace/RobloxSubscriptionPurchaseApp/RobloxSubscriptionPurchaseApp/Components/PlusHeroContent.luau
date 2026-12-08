local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/React")

local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local badge = Foundation.Badge
local badgeVariant = Foundation.Enums.BadgeVariant
local badgeSize = Foundation.Enums.BadgeSize
local useTokens = Foundation.Hooks.useTokens

local GuiService = game:GetService("GuiService")
local FFlagClaimSheetWaitForCampaignStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetWaitForCampaignStrings")
local FFlagClaimSheetNoPaymentRequiredPill = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetNoPaymentRequiredPill")
local FFlagTTOnboardingSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagTTOnboardingSheet")
local fFlagOnboardingSheetLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetLayout
local fFlagOnboardingSheetCompactHero = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetCompactHero

local udim = UDim2.fromScale(0.344, 0.574)

local udim2 = UDim2.fromScale(0.626, 0.405)

local vector2 = Vector2.new(280, 158)

local function PlusHeroContent(props)
	local v5 = useTokens()
	local v6 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small

	local v7 = fFlagOnboardingSheetLayout or FFlagClaimSheetWaitForCampaignStrings and props.omitsMissingTitle == true
	local v8 = FFlagClaimSheetNoPaymentRequiredPill and props.badgeText ~= nil

	local udim3 = UDim2.fromOffset(
		(v6 and 160 or 280) * v5.Config.UI.Scale,
		(v6 and 90 or 158) * v5.Config.UI.Scale
	)
	local accentPictogram = if FFlagTTOnboardingSheet then props.accentPictogram else nil
	local v9 = Vector2.zero

	local udim4 = UDim2.fromOffset(0, 0)
	local udim5 = UDim.new(0, 0)
	local v10, v11

	if accentPictogram then
		v9 = vector2 * v5.Config.UI.Scale

		if fFlagOnboardingSheetLayout and props.twoCardPictogramSize then
			v9 = props.twoCardPictogramSize * v5.Config.UI.Scale
		end

		v10 = v9.Y * 0.55
		udim4 = UDim2.fromOffset(v10, v10)
		udim5 = UDim.new(0, v10 * 0.044)
		v11 = 0.859375
	else
		v10 = 0
		v11 = 0
	end

	local v12 = fFlagOnboardingSheetCompactHero and props.widensTitleGap == true
	local v13

	if props.title or not v7 then
		v13 = React.createElement(text, {
			LayoutOrder = 2,
			Text = props.title,
			tag = {
				["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = v6,
				["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not v6
			},
			RichText = props.titleRichText
		})
	end

	local createElement = React.createElement
	local v15 = {
		LayoutOrder = props.layoutOrder,
		tag = {
			["col gap-small size-full-0 auto-y"] = v12,
			["col gap-xsmall size-full-0 auto-y"] = not v12
		}
	}
	local v17

	if props.pictogram then
		local createElement2 = React.createElement
		local v21

		if accentPictogram then
			local createElement3 = React.createElement
			local v23 = { Size = UDim2.fromOffset(v9.X, v9.Y) }
			local v24 = {
				AccentCard = React.createElement(view, {
					tag = "anchor-center-center",
					Position = udim2,
					Size = udim4,
					Rotation = 15,
					cornerRadius = udim5,
					stroke = {
						Color = v5.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v10 * 0.012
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

			local v25 = if not fFlagOnboardingSheetLayout then React.createElement(view, {
				tag = "anchor-center-center bg-surface-100",
				Position = udim,
				Size = udim4,
				Rotation = -15,
				cornerRadius = udim5,
				ZIndex = 2
			}) else nil
			v24.PrimaryFill = v25
			local v26

			if fFlagOnboardingSheetLayout then
				local createElement4 = React.createElement
				local v28 = {
					tag = "anchor-center-center bg-surface-100",
					Position = udim,
					Size = udim4,
					Rotation = -15,
					cornerRadius = udim5,
					stroke = {
						Color = v5.Color.Content.Emphasis.Color3,
						Transparency = 0.835,
						Thickness = v10 * 0.012
					},
					ZIndex = 2
				}

				local v30 = if fFlagOnboardingSheetCompactHero then React.createElement(view, {
					tag = "size-full bg-shift-100",
					cornerRadius = udim5,
					ZIndex = 0
				}) else nil
				v26 = createElement4(view, v28, {
					BandFill = v30,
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
				v26 = React.createElement(image, {
					Image = props.pictogram.assetId,
					imageStyle = v5.Color.Content.Emphasis,
					ScaleType = Enum.ScaleType.Fit,
					tag = "anchor-center-center",
					Position = udim,
					Size = UDim2.fromScale(v11, v11),
					ZIndex = 3
				})
			end

			v24.Primary = v26
			v21 = createElement3(view, v23, v24)
		else
			v21 = React.createElement(image, {
				Image = props.pictogram.assetId,
				imageStyle = v5.Color.Content.Emphasis,
				ScaleType = Enum.ScaleType.Fit,
				Size = udim3
			})
		end

		v17 = createElement2(view, {
			LayoutOrder = 1,
			tag = "align-x-center size-full-0 auto-y"
		}, {
			PictogramImage = v21
		})
	end

	local v19 = if v8 then React.createElement(
		view,
		{ LayoutOrder = 2, tag = "col gap-xsmall size-full-0 auto-y" },
		{
			NoPaymentPill = React.createElement(badge, {
				LayoutOrder = 1,
				text = props.badgeText,
				variant = badgeVariant.Standard,
				size = badgeSize.Small,
				testId = "ClaimSheet--no-payment-required"
			}),
			HeroTitle = v13
		}
	) else nil

	local v20 = if props.subtitle then React.createElement(text, {
		LayoutOrder = 3,
		Text = props.subtitle,
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
	}) else nil
	return createElement(view, v15, {
		HeroPictogram = v17,
		HeroTitle = if not v8 then v13 else nil,
		TitleWithPill = v19,
		HeroSubtitle = v20
	})
end

return PlusHeroContent
