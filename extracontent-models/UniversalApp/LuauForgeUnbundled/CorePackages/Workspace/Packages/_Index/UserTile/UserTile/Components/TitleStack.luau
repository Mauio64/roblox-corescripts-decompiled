local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/Foundation")
local useTokens = Foundation.Hooks.useTokens
local llama = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/LuaSocialLibrariesDeps").llama
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/Localization").Hooks.useLocalization
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/VerifiedBadges/VerifiedBadge")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Constants")
local LayoutMode = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Enums/LayoutMode")

local TextKeys = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/TextKeys")
local module7 = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Components/InsigniaGroup/InsigniaGroup")
local getInsigniaItems = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Insignia/getInsigniaItems")

local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local icon = Foundation.Icon
local skeleton = Foundation.Skeleton
local enums = Foundation.Enums
local stateLayerAffordance = enums.StateLayerAffordance
local radius = enums.Radius
local iconSize = enums.IconSize
local fFlagProfilePlatformNewProfileHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagProfilePlatformNewProfileHeader
local FFlagUserTileShowShimmerWhenLoading = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Flags/FFlagUserTileShowShimmerWhenLoading")
local fFlagUserTileShowBadges = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUserTileShowBadges
local fFlagEnableBlackbirdCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagEnableBlackbirdCheck
local fFlagHidePremiumIconography = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagHidePremiumIconography
local fFlagUserTileTitleStackAddExtraInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUserTileTitleStackAddExtraInfo
local fFlagUnifyVerifiedBadgeComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagUnifyVerifiedBadgeComponent
local fFlagSocialCarouselInGameTitleMarquee = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagSocialCarouselInGameTitleMarquee

local fFlagProfilePlatformUniformIdentityBadgeSize = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagProfilePlatformUniformIdentityBadgeSize
local fFlagTrustedFriendStarEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/SharedFlags").FFlagTrustedFriendStarEnabled

local v5 = {
	[iconSize.XSmall] = "gap-xxsmall",
	[iconSize.Small] = "gap-xxsmall",
	[iconSize.Medium] = "gap-xsmall"
}

local v6 = { layoutOrder = 2 }

local function TitleStack(options)
	local joined = llama.Dictionary.join(v6, options or {})
	local v7 = useTokens()
	local v8 = joined.layoutMode == LayoutMode.compact and "align-x-center" or "align-x-left"
	local v9

	if joined.titleIcon then
		v9 = React.createElement(image, {
			Image = joined.titleIcon,
			tag = "size-300-300 radius-circle",
			LayoutOrder = 1
		})
	end

	local subtitle = if typeof(joined.subtitle) == "string" then joined.subtitle else nil
	local v10

	if fFlagSocialCarouselInGameTitleMarquee and typeof(joined.subtitle) == "table" then
		v10 = joined.subtitle
	end

	local v11

	if joined.contextualInfo and not subtitle then
		v11 = false
	else
		v11 = joined.layoutMode == LayoutMode.compact or subtitle ~= nil
	end

	local v12 = (joined.titleStyle or v7.Typography.TitleMedium).FontSize - v7.Padding.XSmall * 2
	local v13 = (joined.subtitleStyle or v7.Typography.BodyMedium).FontSize - v7.Padding.XSmall * 2
	local v14 = (joined.contextualInfoStyle or v7.Typography.BodySmall).FontSize - v7.Padding.XSmall * 2

	local v15 = not fFlagUserTileTitleStackAddExtraInfo and 0
		or (joined.extraInfoStyle or v7.Typography.BodySmall).FontSize - v7.Padding.XSmall * 2

	local v16 = if FFlagUserTileShowShimmerWhenLoading then joined.layoutMode == LayoutMode.compact else nil
	local v17, v18, v19, v20

	if FFlagUserTileShowShimmerWhenLoading then
		if v16 then
			v17 = Constants.TITLE_SHIMMER_WIDTH_SCALE_COMPACT
			v18 = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT
			v19 = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT
			v20 = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT
		else
			v17 = Constants.TITLE_SHIMMER_WIDTH_SCALE_WIDE
			v18 = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_WIDE
			v19 = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_WIDE
			v20 = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_WIDE
		end
	end

	local v21 = FFlagUserTileShowShimmerWhenLoading and joined.layoutMode == LayoutMode.compact and "align-x-center" or "align-x-left"

	local v22 = joined.layoutMode == LayoutMode.compact and "size-full-0" or "grow"

	local customTextTruncation = joined.customTextTruncation or Enum.TextTruncate.AtEnd
	local v23 = if fFlagEnableBlackbirdCheck then joined.isRobloxSubscriber == true else nil

	local v24 = not fFlagHidePremiumIconography and (joined.isPremium and not v23)

	local v25 = useLocalization({
		trustedLabel = TextKeys.trustedLabel,
		unfilteredChatLabel = TextKeys.unfilteredChatLabel
	})

	local shouldShowUnfilteredChatIndicator = joined.shouldShowUnfilteredChatIndicator == true
	local v26 = (joined.trustedConnectionIndicatorEnabled and joined.isTrustedConnection) == true
	local v27 = fFlagTrustedFriendStarEnabled and joined.showInsignia == true
	local v28 = not fFlagTrustedFriendStarEnabled or joined.showTrustedLabel ~= false
	local v29 = v26 and v28
	local v30 = joined.badgeSize == iconSize.XSmall and "XSmall"
		or (joined.badgeSize == nil or joined.badgeSize == iconSize.Small) and "Small"
		or "Medium"

	local v31 = not v27 and "gap-xsmall" or v5[v30]
	local v32 = not (subtitle == nil) and subtitle ~= ""

	local createElement = React.createElement
	local v34 = { tag = `{v22} auto-y col`, LayoutOrder = joined.layoutOrder }
	local v36

	if FFlagUserTileShowShimmerWhenLoading and joined.isTitleLoading then
		v36 = React.createElement(
			view,
			{
				tag = `size-full-0 auto-y padding-xsmall {v21}`,
				LayoutOrder = 1
			},
			{
				TitleSkeleton = React.createElement(skeleton, {
					Size = UDim2.new(v17, 0, 0, v12),
					radius = radius.Small
				})
			}
		)
	else
		local createElement2 = React.createElement
		local v38 = {
			tag = `size-full-0 row auto-y gap-xxsmall align-y-center {v8}`,
			LayoutOrder = 1
		}
		local v40

		if fFlagProfilePlatformNewProfileHeader then
			v40 = joined.title

			if v40 then
				local createElement3 = React.createElement
				local v42 = {
					tag = {
						[`row align-y-center content-emphasis {v31}`] = true,
						["auto-xy text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["auto-y size-full-0 text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					LayoutOrder = 2
				}

				local v44 = {
					Title = React.createElement(text, {
						tag = {
							["shrink content-default auto-xy"] = true,
							["text-align-x-left"] = joined.layoutMode == LayoutMode.wide,
							["text-align-x-center"] = joined.layoutMode == LayoutMode.compact
						},
						fontStyle = joined.titleStyle or v7.Typography.TitleMedium,
						Text = joined.title,
						LayoutOrder = 1,
						RichText = true,
						TextTruncate = customTextTruncation
					}),
					BadgesRow = 0,
					InsigniaGroup = 0
				}
				local v45

				if fFlagUserTileShowBadges and not v27 then
					local createElement4 = React.createElement
					local v47 = {
						tag = "row align-y-center auto-xy content-default gap-xxsmall",
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						LayoutOrder = 2
					}

					local v49 = joined.isVerified

					if v49 then
						if fFlagUnifyVerifiedBadgeComponent then
							local createElement5 = React.createElement

							local v52 = if fFlagProfilePlatformUniformIdentityBadgeSize then joined.badgeSize or iconSize.Large else iconSize.Large
							v49 = createElement5(module3, {
								size = v52,
								LayoutOrder = 2
							})
						else
							v49 = React.createElement(
								view,
								{ tag = "auto-xy content-default", LayoutOrder = 2 },
								{
									VerifiedBackplateIcon = React.createElement(Foundation.Icon, {
										name = Foundation.Enums.IconName.VerifiedBackplate,
										size = Foundation.Enums.IconSize.Large,
										style = v7.Color.System.Emphasis,
										AnchorPoint = Vector2.new(0, 0),
										Position = UDim2.fromScale(0, 0),
										ZIndex = 1
									}),
									VerifiedCheckIcon = React.createElement(Foundation.Icon, {
										name = Foundation.Enums.IconName.VerifiedCheck,
										size = Foundation.Enums.IconSize.Large,
										style = {
											Color3 = Color3.fromRGB(255, 255, 255),
											Transparency = 0
										},
										AnchorPoint = Vector2.new(0, 0),
										Position = UDim2.fromScale(0, 0),
										ZIndex = 2
									})
								}
							)
						end
					end

					local v50

					if v23 then
						local createElement5 = React.createElement
						local icon2 = Foundation.Icon
						local v51 = {
							name = Foundation.Enums.IconName.RobloxPlus,
							size = 0,
							style = 0,
							LayoutOrder = 3
						}

						local v52 = if fFlagProfilePlatformUniformIdentityBadgeSize then joined.badgeSize or Foundation.Enums.IconSize.Small else Foundation.Enums.IconSize.Small
						v51.size = v52

						v51.style = v7.Color.Content.Emphasis
						v50 = createElement5(icon2, v51)
					end

					local v51

					if v24 then
						local createElement5 = React.createElement
						local icon2 = Foundation.Icon
						local v52 = {
							name = Foundation.Enums.IconName.Premium,
							size = 0,
							LayoutOrder = 4
						}

						local v53 = if fFlagProfilePlatformUniformIdentityBadgeSize then joined.badgeSize or Foundation.Enums.IconSize.Large else Foundation.Enums.IconSize.Large
						v52.size = v53
						v51 = createElement5(icon2, v52)
					end

					local v52 = joined.isRobloxAdmin

					if v52 then
						local createElement5 = React.createElement
						local icon2 = Foundation.Icon
						local v53 = {
							name = Foundation.Enums.IconName.Tilt,
							size = 0,
							LayoutOrder = 5
						}

						local v54 = if fFlagProfilePlatformUniformIdentityBadgeSize then joined.badgeSize or Foundation.Enums.IconSize.Large else Foundation.Enums.IconSize.Large
						v53.size = v54
						v52 = createElement5(icon2, v53)
					end

					v45 = createElement4(view, v47, {
						VerifiedBadge = v49,
						SubscriptionBadge = v50,
						PremiumBadge = v51,
						AdminBadge = v52
					})
				end

				v44.BadgesRow = v45

				local v46 = if v27 then React.createElement(module7, {
					items = getInsigniaItems({
						isTrustedConnection = v26,
						isVerified = joined.isVerified,
						isRobloxSubscriber = v23,
						isRobloxAdmin = joined.isRobloxAdmin
					}),
					size = v30,
					onActivated = joined.onInsigniaActivated,
					layoutOrder = 2
				}) else nil
				v44.InsigniaGroup = v46
				v40 = createElement3(view, v42, v44)
			end
		elseif joined.title then
			v40 = React.createElement(text, {
				tag = {
					["content-emphasis"] = true,
					["auto-xy text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["auto-y size-full-0 text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.titleStyle or v7.Typography.TitleMedium,
				Text = joined.title,
				LayoutOrder = 2,
				RichText = true,
				TextTruncate = customTextTruncation
			}) or nil
		end

		v36 = createElement2(view, v38, { TitleIcon = v9, TitleText = v40 })
	end

	if not v10 then
		if FFlagUserTileShowShimmerWhenLoading and joined.isSubtitleLoading then
			v10 = React.createElement(
				view,
				{
					tag = `size-full-0 auto-y padding-xsmall {v21}`,
					LayoutOrder = 2
				},
				{
					SubtitleSkeleton = React.createElement(skeleton, {
						Size = UDim2.new(v18, 0, 0, v13),
						radius = radius.Small
					})
				}
			)
		elseif v11 or shouldShowUnfilteredChatIndicator then
			local createElement2 = React.createElement
			local v38 = {
				tag = {
					["row auto-y size-full-0 align-y-center"] = true,
					["align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				LayoutOrder = 2,
				onActivated = joined.onSubtitleClicked and function()
					joined.onSubtitleClicked()
				end or nil,
				stateLayer = joined.onSubtitleClicked and {
					affordance = stateLayerAffordance.None
				} or nil
			}

			local v39 = {
				SubtitleText = React.createElement(text, {
					tag = {
						["auto-xy shrink content-default"] = true,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					fontStyle = joined.subtitleStyle or v7.Typography.BodyMedium,
					Text = subtitle or "",
					LayoutOrder = 1,
					RichText = true,
					TextTruncate = customTextTruncation
				}),
				TCTextLabel = 0,
				UnfilteredChatLabel = 0
			}

			local v40 = if v29 then React.createElement(text, {
				tag = {
					["auto-xy content-default"] = true,
					["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.subtitleStyle or v7.Typography.BodyMedium,
				Text = (v32 and " • " or "") .. v25.trustedLabel,
				LayoutOrder = 2,
				RichText = true,
				TextTruncate = customTextTruncation
			}) else nil
			v39.TCTextLabel = v40

			local v41 = if shouldShowUnfilteredChatIndicator then React.createElement(text, {
				tag = {
					["auto-xy content-default"] = true,
					["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.subtitleStyle or v7.Typography.BodyMedium,
				Text = ((v32 or v29) and " • " or "") .. v25.unfilteredChatLabel,
				LayoutOrder = 3,
				RichText = true,
				TextTruncate = customTextTruncation
			}) else nil
			v39.UnfilteredChatLabel = v41
			v10 = createElement2(view, v38, v39)
		else
			v10 = nil
		end
	end

	local v37

	if FFlagUserTileShowShimmerWhenLoading and joined.isContextualInfoLoading then
		v37 = React.createElement(
			view,
			{
				tag = `size-full-0 auto-y padding-xsmall {v21}`,
				LayoutOrder = 3
			},
			{
				ContextualInfoSkeleton = React.createElement(skeleton, {
					Size = UDim2.new(v19, 0, 0, v14),
					radius = radius.Small
				})
			}
		)
	elseif joined.contextualInfo then
		local v38

		if joined.contextualInfoIcon then
			v38 = React.createElement(view, {
				tag = {
					["row align-y-center gap-xsmall size-full-0 auto-y"] = true,
					["align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				LayoutOrder = 3
			}, {
				ContextualInfoIcon = React.createElement(icon, {
					name = joined.contextualInfoIcon,
					size = iconSize.XSmall,
					LayoutOrder = 1
				}),
				ContextualInfoText = React.createElement(text, {
					tag = { ["shrink auto-xy"] = true },
					fontStyle = joined.contextualInfoStyle or v7.Typography.BodySmall,
					TextTruncate = customTextTruncation,
					Text = joined.contextualInfo,
					LayoutOrder = 2,
					RichText = true
				})
			})
		else
			v38 = React.createElement(text, {
				tag = {
					["size-full-0 auto-y"] = true,
					["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.contextualInfoStyle or v7.Typography.BodySmall,
				TextTruncate = customTextTruncation,
				Text = joined.contextualInfo,
				LayoutOrder = 3,
				RichText = true
			})
		end

		v37 = v38 or nil
	end

	local v38

	if fFlagUserTileTitleStackAddExtraInfo and joined.isExtraInfoLoading then
		v38 = React.createElement(
			view,
			{
				tag = `size-full-0 auto-y padding-xsmall {v21}`,
				LayoutOrder = 4
			},
			{
				ExtraInfoSkeleton = React.createElement(skeleton, {
					Size = UDim2.new(v20, 0, 0, v15),
					radius = radius.Small
				})
			}
		)
	elseif fFlagUserTileTitleStackAddExtraInfo and joined.extraInfo then
		v38 = React.createElement(text, {
			tag = {
				["size-full-0 auto-y"] = true,
				["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
				["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
			},
			fontStyle = joined.extraInfoStyle or v7.Typography.BodySmall,
			TextTruncate = customTextTruncation,
			Text = joined.extraInfo,
			LayoutOrder = 4,
			RichText = true,
			onActivated = joined.onExtraInfoClicked,
			stateLayer = joined.onExtraInfoClicked and {
				affordance = stateLayerAffordance.None
			} or nil
		})
	end

	return createElement(view, v34, {
		Title = v36,
		Subtitle = v10,
		ContextualInfo = v37,
		ExtraInfo = v38
	})
end

return TitleStack
