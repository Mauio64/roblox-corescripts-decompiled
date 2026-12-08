local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/Foundation")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/AvatarExperienceCommon")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/RoactUtils").Hooks.RoactRodux.useSelector
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/Localization").Hooks.useLocalization

require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Api/GetMarketplaceOffersBanner/MarketplaceOffersBannerTypes")
local getFoundationIconName = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/CatalogOffersBanner/getFoundationIconName")

local axPartialPageModal = AvatarExperienceCommon.Components.AXPartialPageModal

local useTokens = Foundation.Hooks.useTokens
local iconName = Foundation.Enums.IconName
local iconVariant = Foundation.Enums.IconVariant
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize

local fFlagAXPartialPageModalBackgroundShim = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/AvatarExperienceFlags").FFlagAXPartialPageModalBackgroundShim

local udim = UDim2.new(0.5, -82, 0.5, 12)

local udim2 = UDim2.new(0.5, 92, 0.5, -19)

local function selectScreenSize(p2)
	return p2.ScreenSize
end

local function getTermsScrollHeight(p2)
	local v5 = p2.X < 540

	return (math.clamp(math.floor(p2.Y * (v5 and 0.35 or 0.5)), 180, v5 and 280 or 230))
end

local function RichTextBlock(props)
	return React.createElement(Foundation.Text, {
		tag = props.tag,
		Text = props.segment,
		RichText = true,
		LayoutOrder = props.layoutOrder
	})
end

local function HeroFrame(props)
	local v5 = useTokens()

	return React.createElement(Foundation.View, {
		testId = props.testId,
		tag = "bg-surface-100 stroke-standard stroke-emphasis",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = props.position,
		Size = UDim2.fromOffset(props.framePx, props.framePx),
		Rotation = props.rotation,
		ZIndex = props.zIndex,
		cornerRadius = UDim.new(0, v5.Radius.Small)
	}, {
		IconCenter = React.createElement(
			Foundation.View,
			{ tag = "size-full col align-x-center align-y-center" },
			{
				Glyph = React.createElement(Foundation.Icon, {
					testId = `{props.testId}Icon`,
					name = props.iconName,
					variant = iconVariant.Regular,
					size = props.iconSize,
					style = v5.Color.Content.Emphasis
				})
			}
		)
	})
end

local function CatalogOffersBannerOfferModals(props)
	local v5 = useTokens()
	local v6 = useLocalization({
		viewTermsButtonText = "Feature.Catalog.Action.ViewTerms"
	})

	local modal = props.modal
	local onOpenTermsModal = props.onOpenTermsModal
	local termsBody = modal.termsBody
	local v7 = not (termsBody == nil) and termsBody ~= ""
	local v8 = if v7 then modal.offerBodyLinkText .. " " else modal.offerBodyLinkText
	local v9 = useSelector(selectScreenSize)
	local v10 = v9.X < 540

	local v11 = math.clamp(math.floor(v9.Y * (v10 and 0.35 or 0.5)), 180, v10 and 280 or 230)

	local createElement = React.createElement
	local view = Foundation.View

	local v14 = if v8 ~= "" then React.createElement(RichTextBlock, {
		segment = v8,
		tag = "auto-xy text-body-medium text-wrap text-align-x-left",
		layoutOrder = 1
	}) else nil

	local v15 = if v7 then React.createElement(Foundation.Text, {
		tag = "auto-xy text-body-medium text-wrap text-align-x-left content-muted",
		Text = `<u>{v6.viewTermsButtonText}</u>`,
		RichText = true,
		onActivated = onOpenTermsModal,
		LayoutOrder = 2
	}) else nil
	local element = createElement(
		view,
		{ tag = "row wrap align-x-left align-y-top gap-xsmall size-full-0 auto-y" },
		{ Body = v14, TermsLink = v15 }
	)
	local v16

	if props.offersModalOpen then
		v16 = React.createElement(axPartialPageModal, {
			visible = true,
			onBackgroundPress = props.onCloseOffersModal,
			hasBackgroundShim = fFlagAXPartialPageModalBackgroundShim and true or nil,
			buttonStackProps = {
				rowLayout = false,
				buttons = {
					{
						props = {
							text = props.okButtonText,
							variant = buttonVariant.Emphasis,
							size = inputSize.Medium,
							onActivated = props.onCloseOffersModal
						}
					}
				}
			}
		}, {
			ViewFrame = React.createElement(
				Foundation.View,
				{
					tag = "col align-x-left align-y-top size-full-0 auto-y padding-bottom-xxlarge"
				},
				{
					Contents = React.createElement(
						Foundation.View,
						{ tag = "col align-x-left gap-medium size-full-0 auto-y" },
						{
							HeroIcon = React.createElement(
								Foundation.View,
								{
									tag = "row align-x-center align-y-center auto-y padding-bottom-xxlarge",
									LayoutOrder = 0,
									Size = UDim2.new(1, 0, 0, 136)
								},
								{
									HeroIconSlot = React.createElement(
										Foundation.View,
										{
											Size = UDim2.fromOffset(136, 136),
											BackgroundTransparency = 1
										},
										{
											HeroFrameLeft = React.createElement(HeroFrame, {
												framePx = 74,
												position = udim,
												rotation = 15,
												zIndex = 1,
												iconName = iconName.Shirt,
												iconSize = v5.Size.Size_1200,
												testId = "CatalogOffersModalHeroFrameLeft"
											}),
											HeroFrameRight = React.createElement(HeroFrame, {
												framePx = 84,
												position = udim2,
												rotation = 15,
												zIndex = 1,
												iconName = iconName.Shoe,
												iconSize = v5.Size.Size_1200,
												testId = "CatalogOffersModalHeroFrameRight"
											}),
											HeroFrame = React.createElement(HeroFrame, {
												framePx = v5.Size.Size_2600,
												position = UDim2.fromScale(0.5, 0.5),
												rotation = -15,
												zIndex = 2,
												iconName = getFoundationIconName(modal.modalHeroIcon),
												iconSize = v5.Size.Size_1600,
												testId = "CatalogOffersModalHeroFrame"
											})
										}
									)
								}
							),
							ModalTitle = React.createElement(Foundation.Text, {
								tag = "size-full-0 auto-xy padding-bottom-small text-heading-small text-wrap text-align-x-left",
								Text = modal.modalTitle,
								LayoutOrder = 1
							}),
							ModalBody = React.createElement(
								Foundation.View,
								{ tag = "size-full-0 auto-y", LayoutOrder = 2 },
								{ Body = element }
							)
						}
					)
				}
			)
		})
	end

	local v17

	if props.termsModalOpen and v7 then
		local createElement2 = React.createElement

		local v19 = {
			visible = true,
			onBackgroundPress = props.onCloseTermsModal,
			hasBackgroundShim = fFlagAXPartialPageModalBackgroundShim and true or nil,
			buttonStackProps = {
				rowLayout = false,
				buttons = {
					{
						props = {
							text = props.okButtonText,
							variant = buttonVariant.Standard,
							size = inputSize.Medium,
							onActivated = props.onCloseTermsModal
						}
					}
				}
			}
		}

		local createElement3 = React.createElement
		local view2 = Foundation.View

		local v23 = if modal.termsModalTitle then React.createElement(Foundation.Text, {
			tag = "size-full-0 auto-xy text-heading-small text-wrap text-align-x-left",
			Text = modal.termsModalTitle,
			LayoutOrder = 1
		}) else nil
		v17 = createElement2(axPartialPageModal, v19, {
			ViewFrame = createElement3(
				view2,
				{
					tag = "col align-x-left gap-medium size-full-0 auto-y padding-bottom-large"
				},
				{
					TermsTitle = v23,
					TermsScroll = React.createElement(Foundation.ScrollView, {
						LayoutOrder = 2,
						Size = UDim2.new(1, 0, 0, v11),
						scroll = {
							scrollBarVisibility = Foundation.Enums.Visibility.None,
							ScrollingDirection = Enum.ScrollingDirection.Y,
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							CanvasSize = UDim2.fromScale(0, 1)
						},
						selection = { Selectable = false }
					}, {
						TermsBody = React.createElement(Foundation.Text, {
							tag = "size-full-0 auto-xy padding-bottom-large text-body-medium text-wrap text-align-x-left",
							Text = termsBody or "",
							RichText = true,
							selection = { Selectable = false }
						})
					})
				}
			)
		})
	end

	return React.createElement(React.Fragment, nil, {
		OffersModal = v16,
		TermsModal = v17
	})
end

return CatalogOffersBannerOfferModals
