local UserTile = script:FindFirstAncestor("UserTile")
local parent = UserTile.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local LuaSocialLibrariesDeps = require(parent.LuaSocialLibrariesDeps)
local llama = LuaSocialLibrariesDeps.llama
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local VerifiedBadge = require(parent.VerifiedBadges.VerifiedBadge)

local Constants = require(UserTile.Constants)
local LayoutMode = require(script.Parent.Parent.Enums.LayoutMode)

local TextKeys = require(UserTile.TextKeys)
local InsigniaGroup = require(UserTile.Components.InsigniaGroup.InsigniaGroup)
local getInsigniaItems = require(UserTile.Insignia.getInsigniaItems)

local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Enums = Foundation.Enums
local StateLayerAffordance = Enums.StateLayerAffordance
local Radius = Enums.Radius
local IconSize = Enums.IconSize
local SharedFlags = require(parent.SharedFlags)
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagUserTileShowShimmerWhenLoading = require(UserTile.Flags.FFlagUserTileShowShimmerWhenLoading)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagUserTileShowBadges = SharedFlags2.FFlagUserTileShowBadges
local SharedFlags3 = require(parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags3.FFlagEnableBlackbirdCheck
local SharedFlags4 = require(parent.SharedFlags)
local FFlagHidePremiumIconography = SharedFlags4.FFlagHidePremiumIconography
local SharedFlags5 = require(parent.SharedFlags)
local FFlagUserTileTitleStackAddExtraInfo = SharedFlags5.FFlagUserTileTitleStackAddExtraInfo
local SharedFlags6 = require(parent.SharedFlags)
local FFlagUnifyVerifiedBadgeComponent = SharedFlags6.FFlagUnifyVerifiedBadgeComponent
local SharedFlags7 = require(parent.SharedFlags)
local FFlagSocialCarouselInGameTitleMarquee = SharedFlags7.FFlagSocialCarouselInGameTitleMarquee

local SharedFlags8 = require(parent.SharedFlags)
local FFlagProfilePlatformUniformIdentityBadgeSize = SharedFlags8.FFlagProfilePlatformUniformIdentityBadgeSize
local SharedFlags9 = require(parent.SharedFlags)
local FFlagTrustedFriendStarEnabled = SharedFlags9.FFlagTrustedFriendStarEnabled

local v = {
	[IconSize.XSmall] = "gap-xxsmall",
	[IconSize.Small] = "gap-xxsmall",
	[IconSize.Medium] = "gap-xsmall"
}

local v2 = { layoutOrder = 2 }

local function TitleStack(options)
	local joined = llama.Dictionary.join(v2, options or {})
	local v3 = useTokens()
	local v4 = joined.layoutMode == LayoutMode.compact and "align-x-center" or "align-x-left"
	local titleIcon

	if joined.titleIcon then
		titleIcon = React.createElement(Image, {
			Image = joined.titleIcon,
			tag = "size-300-300 radius-circle",
			LayoutOrder = 1
		})
	end

	local subtitle

	if typeof(joined.subtitle) == "string" then
		subtitle = joined.subtitle
	end

	local subtitle2

	if FFlagSocialCarouselInGameTitleMarquee and typeof(joined.subtitle) == "table" then
		subtitle2 = joined.subtitle
	end

	local v5

	if joined.contextualInfo and not subtitle then
		v5 = false
	else
		v5 = joined.layoutMode == LayoutMode.compact or subtitle ~= nil
	end

	local v6 = (joined.titleStyle or v3.Typography.TitleMedium).FontSize - v3.Padding.XSmall * 2
	local v7 = (joined.subtitleStyle or v3.Typography.BodyMedium).FontSize - v3.Padding.XSmall * 2
	local v8 = (joined.contextualInfoStyle or v3.Typography.BodySmall).FontSize - v3.Padding.XSmall * 2

	local v9 = not FFlagUserTileTitleStackAddExtraInfo and 0
		or (joined.extraInfoStyle or v3.Typography.BodySmall).FontSize - v3.Padding.XSmall * 2
	local v10

	if FFlagUserTileShowShimmerWhenLoading then
		v10 = joined.layoutMode == LayoutMode.compact
	end

	local v11, v12, v13, v14

	if FFlagUserTileShowShimmerWhenLoading then
		if v10 then
			v11 = Constants.TITLE_SHIMMER_WIDTH_SCALE_COMPACT
			v12 = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT
			v13 = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT
			v14 = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT
		else
			v11 = Constants.TITLE_SHIMMER_WIDTH_SCALE_WIDE
			v12 = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_WIDE
			v13 = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_WIDE
			v14 = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_WIDE
		end
	end

	local v15 = FFlagUserTileShowShimmerWhenLoading and joined.layoutMode == LayoutMode.compact and "align-x-center"
		or "align-x-left"

	local v16 = joined.layoutMode == LayoutMode.compact and "size-full-0" or "grow"

	local customTextTruncation = joined.customTextTruncation or Enum.TextTruncate.AtEnd
	local isRobloxSubscriber

	if FFlagEnableBlackbirdCheck then
		isRobloxSubscriber = joined.isRobloxSubscriber == true
	end

	local v17

	if FFlagHidePremiumIconography then
		v17 = false
	else
		v17 = joined.isPremium and not isRobloxSubscriber
	end

	local v18 = useLocalization({
		trustedLabel = TextKeys.trustedLabel,
		unfilteredChatLabel = TextKeys.unfilteredChatLabel
	})

	local shouldShowUnfilteredChatIndicator = joined.shouldShowUnfilteredChatIndicator == true
	local isTrustedConnection = (joined.trustedConnectionIndicatorEnabled and joined.isTrustedConnection) == true
	local v19 = FFlagTrustedFriendStarEnabled and joined.showInsignia == true
	local v20 = not FFlagTrustedFriendStarEnabled or joined.showTrustedLabel ~= false
	local v21 = isTrustedConnection and v20
	local size = joined.badgeSize == IconSize.XSmall and "XSmall"
		or (joined.badgeSize == nil or joined.badgeSize == IconSize.Small) and "Small"
		or "Medium"

	local v22 = not v19 and "gap-xsmall" or v[size]
	local v23

	if subtitle == nil then
		v23 = false
	else
		v23 = subtitle ~= ""
	end

	local createElement = React.createElement
	local v24 = { tag = `{v16} auto-y col`, LayoutOrder = joined.layoutOrder }
	local title

	if FFlagUserTileShowShimmerWhenLoading and joined.isTitleLoading then
		title = React.createElement(View, {
			tag = `size-full-0 auto-y padding-xsmall {v15}`,
			LayoutOrder = 1
		}, {
			TitleSkeleton = React.createElement(Skeleton, {
				Size = UDim2.new(v11, 0, 0, v6),
				radius = Radius.Small
			})
		})
	else
		local createElement2 = React.createElement
		local v25 = {
			tag = `size-full-0 row auto-y gap-xxsmall align-y-center {v4}`,
			LayoutOrder = 1
		}
		local titleText

		if FFlagProfilePlatformNewProfileHeader then
			titleText = joined.title

			if titleText then
				local createElement3 = React.createElement
				local v26 = {
					tag = {
						[`row align-y-center content-emphasis {v22}`] = true,
						["auto-xy text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["auto-y size-full-0 text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					LayoutOrder = 2
				}

				local v27 = {
					Title = React.createElement(Text, {
						tag = {
							["shrink content-default auto-xy"] = true,
							["text-align-x-left"] = joined.layoutMode == LayoutMode.wide,
							["text-align-x-center"] = joined.layoutMode == LayoutMode.compact
						},
						fontStyle = joined.titleStyle or v3.Typography.TitleMedium,
						Text = joined.title,
						LayoutOrder = 1,
						RichText = true,
						TextTruncate = customTextTruncation
					}),
					BadgesRow = 0,
					InsigniaGroup = 0
				}
				local badgesRow

				if FFlagUserTileShowBadges and not v19 then
					local createElement4 = React.createElement
					local v28 = {
						tag = "row align-y-center auto-xy content-default gap-xxsmall",
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						LayoutOrder = 2
					}

					local verifiedBadge = joined.isVerified

					if verifiedBadge then
						if FFlagUnifyVerifiedBadgeComponent then
							local createElement5 = React.createElement
							local size2

							if FFlagProfilePlatformUniformIdentityBadgeSize then
								size2 = joined.badgeSize or IconSize.Large
							else
								size2 = IconSize.Large
							end

							verifiedBadge = createElement5(VerifiedBadge, {
								size = size2,
								LayoutOrder = 2
							})
						else
							verifiedBadge = React.createElement(
								View,
								{ tag = "auto-xy content-default", LayoutOrder = 2 },
								{
									VerifiedBackplateIcon = React.createElement(Foundation.Icon, {
										name = Foundation.Enums.IconName.VerifiedBackplate,
										size = Foundation.Enums.IconSize.Large,
										style = v3.Color.System.Emphasis,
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

					local subscriptionBadge

					if isRobloxSubscriber then
						local createElement5 = React.createElement
						local icon = Foundation.Icon
						local v29 = {
							name = Foundation.Enums.IconName.RobloxPlus,
							size = 0,
							style = 0,
							LayoutOrder = 3
						}
						local size2

						if FFlagProfilePlatformUniformIdentityBadgeSize then
							size2 = joined.badgeSize or Foundation.Enums.IconSize.Small
						else
							size2 = Foundation.Enums.IconSize.Small
						end

						v29.size = size2

						v29.style = v3.Color.Content.Emphasis
						subscriptionBadge = createElement5(icon, v29)
					end

					local premiumBadge

					if v17 then
						local createElement5 = React.createElement
						local icon = Foundation.Icon
						local v29 = {
							name = Foundation.Enums.IconName.Premium,
							size = 0,
							LayoutOrder = 4
						}
						local size2

						if FFlagProfilePlatformUniformIdentityBadgeSize then
							size2 = joined.badgeSize or Foundation.Enums.IconSize.Large
						else
							size2 = Foundation.Enums.IconSize.Large
						end

						v29.size = size2
						premiumBadge = createElement5(icon, v29)
					end

					local adminBadge = joined.isRobloxAdmin

					if adminBadge then
						local createElement5 = React.createElement
						local icon = Foundation.Icon
						local v29 = {
							name = Foundation.Enums.IconName.Tilt,
							size = 0,
							LayoutOrder = 5
						}
						local size2

						if FFlagProfilePlatformUniformIdentityBadgeSize then
							size2 = joined.badgeSize or Foundation.Enums.IconSize.Large
						else
							size2 = Foundation.Enums.IconSize.Large
						end

						v29.size = size2
						adminBadge = createElement5(icon, v29)
					end

					badgesRow = createElement4(View, v28, {
						VerifiedBadge = verifiedBadge,
						SubscriptionBadge = subscriptionBadge,
						PremiumBadge = premiumBadge,
						AdminBadge = adminBadge
					})
				end

				v27.BadgesRow = badgesRow
				local insigniaGroup

				if v19 then
					insigniaGroup = React.createElement(InsigniaGroup, {
						items = getInsigniaItems({
							isTrustedConnection = isTrustedConnection,
							isVerified = joined.isVerified,
							isRobloxSubscriber = isRobloxSubscriber,
							isRobloxAdmin = joined.isRobloxAdmin
						}),
						size = size,
						onActivated = joined.onInsigniaActivated,
						layoutOrder = 2
					})
				end

				v27.InsigniaGroup = insigniaGroup
				titleText = createElement3(View, v26, v27)
			end
		elseif joined.title then
			titleText = React.createElement(Text, {
				tag = {
					["content-emphasis"] = true,
					["auto-xy text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["auto-y size-full-0 text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.titleStyle or v3.Typography.TitleMedium,
				Text = joined.title,
				LayoutOrder = 2,
				RichText = true,
				TextTruncate = customTextTruncation
			}) or nil
		end

		title = createElement2(View, v25, { TitleIcon = titleIcon, TitleText = titleText })
	end

	if not subtitle2 then
		if FFlagUserTileShowShimmerWhenLoading and joined.isSubtitleLoading then
			subtitle2 = React.createElement(
				View,
				{
					tag = `size-full-0 auto-y padding-xsmall {v15}`,
					LayoutOrder = 2
				},
				{
					SubtitleSkeleton = React.createElement(Skeleton, {
						Size = UDim2.new(v12, 0, 0, v7),
						radius = Radius.Small
					})
				}
			)
		elseif v5 or shouldShowUnfilteredChatIndicator then
			local createElement2 = React.createElement
			local v25 = {
				tag = {
					["row auto-y size-full-0 align-y-center"] = true,
					["align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				LayoutOrder = 2,
				onActivated = joined.onSubtitleClicked and function()
					joined.onSubtitleClicked()
				end or nil,
				stateLayer = joined.onSubtitleClicked and { affordance = StateLayerAffordance.None } or nil
			}

			local v26 = {
				SubtitleText = React.createElement(Text, {
					tag = {
						["auto-xy shrink content-default"] = true,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					fontStyle = joined.subtitleStyle or v3.Typography.BodyMedium,
					Text = subtitle or "",
					LayoutOrder = 1,
					RichText = true,
					TextTruncate = customTextTruncation
				}),
				TCTextLabel = 0,
				UnfilteredChatLabel = 0
			}
			local tcTextLabel

			if v21 then
				tcTextLabel = React.createElement(Text, {
					tag = {
						["auto-xy content-default"] = true,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					fontStyle = joined.subtitleStyle or v3.Typography.BodyMedium,
					Text = (v23 and " • " or "") .. v18.trustedLabel,
					LayoutOrder = 2,
					RichText = true,
					TextTruncate = customTextTruncation
				})
			end

			v26.TCTextLabel = tcTextLabel
			local unfilteredChatLabel

			if shouldShowUnfilteredChatIndicator then
				unfilteredChatLabel = React.createElement(Text, {
					tag = {
						["auto-xy content-default"] = true,
						["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
						["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
					},
					fontStyle = joined.subtitleStyle or v3.Typography.BodyMedium,
					Text = ((v23 or v21) and " • " or "") .. v18.unfilteredChatLabel,
					LayoutOrder = 3,
					RichText = true,
					TextTruncate = customTextTruncation
				})
			end

			v26.UnfilteredChatLabel = unfilteredChatLabel
			subtitle2 = createElement2(View, v25, v26)
		else
			subtitle2 = nil
		end
	end

	local contextualInfo

	if FFlagUserTileShowShimmerWhenLoading and joined.isContextualInfoLoading then
		contextualInfo = React.createElement(
			View,
			{
				tag = `size-full-0 auto-y padding-xsmall {v15}`,
				LayoutOrder = 3
			},
			{
				ContextualInfoSkeleton = React.createElement(Skeleton, {
					Size = UDim2.new(v13, 0, 0, v8),
					radius = Radius.Small
				})
			}
		)
	elseif joined.contextualInfo then
		local v25

		if joined.contextualInfoIcon then
			v25 = React.createElement(View, {
				tag = {
					["row align-y-center gap-xsmall size-full-0 auto-y"] = true,
					["align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				LayoutOrder = 3
			}, {
				ContextualInfoIcon = React.createElement(Icon, {
					name = joined.contextualInfoIcon,
					size = IconSize.XSmall,
					LayoutOrder = 1
				}),
				ContextualInfoText = React.createElement(Text, {
					tag = { ["shrink auto-xy"] = true },
					fontStyle = joined.contextualInfoStyle or v3.Typography.BodySmall,
					TextTruncate = customTextTruncation,
					Text = joined.contextualInfo,
					LayoutOrder = 2,
					RichText = true
				})
			})
		else
			v25 = React.createElement(Text, {
				tag = {
					["size-full-0 auto-y"] = true,
					["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
					["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
				},
				fontStyle = joined.contextualInfoStyle or v3.Typography.BodySmall,
				TextTruncate = customTextTruncation,
				Text = joined.contextualInfo,
				LayoutOrder = 3,
				RichText = true
			})
		end

		contextualInfo = v25 or nil
	end

	local extraInfo

	if FFlagUserTileTitleStackAddExtraInfo and joined.isExtraInfoLoading then
		extraInfo = React.createElement(View, {
			tag = `size-full-0 auto-y padding-xsmall {v15}`,
			LayoutOrder = 4
		}, {
			ExtraInfoSkeleton = React.createElement(Skeleton, {
				Size = UDim2.new(v14, 0, 0, v9),
				radius = Radius.Small
			})
		})
	elseif FFlagUserTileTitleStackAddExtraInfo and joined.extraInfo then
		extraInfo = React.createElement(Text, {
			tag = {
				["size-full-0 auto-y"] = true,
				["text-align-x-center"] = joined.layoutMode == LayoutMode.compact,
				["text-align-x-left"] = joined.layoutMode == LayoutMode.wide
			},
			fontStyle = joined.extraInfoStyle or v3.Typography.BodySmall,
			TextTruncate = customTextTruncation,
			Text = joined.extraInfo,
			LayoutOrder = 4,
			RichText = true,
			onActivated = joined.onExtraInfoClicked,
			stateLayer = joined.onExtraInfoClicked and { affordance = StateLayerAffordance.None } or nil
		})
	end

	return createElement(View, v24, {
		Title = title,
		Subtitle = subtitle2,
		ContextualInfo = contextualInfo,
		ExtraInfo = extraInfo
	})
end

return TitleStack
