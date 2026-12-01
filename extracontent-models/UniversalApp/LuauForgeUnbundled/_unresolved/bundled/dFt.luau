local module = require("@luauforge/bundled/dBg")
local module2 = require("@luauforge/bundled/dBh")
local module3 = require("@luauforge/bundled/dBk")
require("@luauforge/bundled/dBm")
local module4 = require("@luauforge/bundled/dAo")
local gameSortGroups = module4.GameSortGroups
local omniFeedConstants = module4.OmniFeedConstants
local formFactor = require("@luauforge/bundled/dCp").Enums.FormFactor
local appPage = require("@luauforge/bundled/dBo").AppPage
local mutedError = require("@luauforge/bundled/dBv").mutedError
local parseBooleanString = require("@luauforge/bundled/dAK").parseBooleanString

local module5 = require("@luauforge/bundled/dFc")
local module6 = require("@luauforge/bundled/dFu")

local fFlagLuaAppHeaderButtonText = require("@luauforge/bundled/dAL").FFlagLuaAppHeaderButtonText
local fIntLuaAppDelayImpressionsMaxUpdates = require("@luauforge/bundled/dAL").FIntLuaAppDelayImpressionsMaxUpdates

local defineFastFlag = game:DefineFastFlag("LuaAppForceLowResMural", false)
local module7 = require("@luauforge/bundled/dFv")

local fFlagLuaAppCompositionAlways = require("@luauforge/bundled/dAL").FFlagLuaAppCompositionAlways

local fFlagLuaAppUsePrevalidatedVideoGamePlayability = require("@luauforge/bundled/dAL").FFlagLuaAppUsePrevalidatedVideoGamePlayability
local fFlagLuaAppContinueSortInstantPlay = require("@luauforge/bundled/dAL").FFlagLuaAppContinueSortInstantPlay

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require("@luauforge/bundled/dAL").FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local GAME_CAROUSEL_SIDE_COMPACT_PADDING = module4.Constants.GAME_CAROUSEL_SIDE_COMPACT_PADDING
local GAME_CAROUSEL_SIDE_WIDE_PADDING = module4.Constants.GAME_CAROUSEL_SIDE_WIDE_PADDING

local extended = module.PureComponent:extend("GameCarouselFeedItem")

extended.validateProps = module3.strictInterface({
	[module6.key] = module6.interface,
	sortIndex = module3.number,
	isOmni = module3.boolean,
	topicLayoutData = module3.optional(module3.table),
	formFactor = module3.string,
	sortName = module3.string
})

function extended.render(p2)
	local sortIndex = p2.props.sortIndex
	local sortName = p2.props.sortName

	local formFactor2 = p2.props.formFactor
	local scrollViewPositionChangedSignal = p2.props[module6.key].scrollViewPositionChangedSignal
	local appPage2 = p2.props[module6.key].appPage
	local feedItemStartRow = p2.props[module6.key].feedItemStartRow

	local v5 = nil

	local v6 = "Narrow"
	local v7 = nil
	local v8, v9, v10, v11, v12, v13, v14

	if p2.props.topicLayoutData then
		v8 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ComponentType]

		if v8 then
			v6 = v8 == omniFeedConstants.ComponentTypeDataKeys.EventTile and "Event"
				or v8 == omniFeedConstants.ComponentTypeDataKeys.GridTile and "Wide"
				or v6

			v5 = v6 == "Wide" or v6 == "Event"
		end

		v9 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.LinkPath]
		v10 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.SubtitleLinkPath]
		v11 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.AmpUpsellFeatureName]
		v12 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.AmpUpsellNamespace]
		v13 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PlayerCountStyle]
		v14 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PlayButtonStyle]

		if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and p2.props.topicLayoutData then
			local v15 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PersonalizedRecommendationsSurfaceKey]

			if typeof(v15) == "string" and v15 ~= "" then
				v7 = v15
			end
		end
	end

	local v15

	if p2.props.topicLayoutData then
		local v16 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.IsSponsoredFooterAllowed]
		v15 = not (v16 == nil) and v16 == "true"
	end

	local v16

	if p2.props.topicLayoutData then
		local v17 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HideSeeAll]
		v16 = not (v17 == nil) and v17 == "true"
	end

	local v17

	if p2.props.topicLayoutData then
		v17 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.InfoText]
	end

	local v18 = nil

	if p2.props.topicLayoutData then
		local v19 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EndTimestamp]

		if v19 then
			v18 = tonumber(v19)

			if v18 == nil then
				mutedError(string.format("Unable to convert `endTimestamp` to number with value: %s", v19))
			end
		end
	end

	local v19

	if p2.props.topicLayoutData then
		v19 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.CountdownString]

		if v19 ~= nil and v19 ~= "" and not (v19:find("{hours}") and v19:find("{minutes}")) then
			mutedError(string.format(
				"Invalid `countdownString` missing placeholder strings {hours} or {minutes}: %s",
				v19
			))
			v19 = nil
		end
	end

	local v20 = nil

	if p2.props.topicLayoutData then
		local v21 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.BackgroundImageAssetId]

		if v21 and v21 ~= "" then
			if defineFastFlag then
				v20 = `rbxthumb://type=Asset&id={v21}&w=384&h=216`
			else
				v20 = `rbxthumb://type=Asset&id={v21}&w=768&h=432`
			end
		end
	end

	local v21

	if fFlagLuaAppHeaderButtonText and p2.props.topicLayoutData then
		v21 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HeaderButtonText]
	end

	local v22 = nil
	local v23 = nil
	local v24 = nil
	local v25, v26, v27

	if p2.props.topicLayoutData then
		v25 = parseBooleanString(p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HideTileMetadata])

		v26 = parseBooleanString(p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HideTileTitle])

		v27 = parseBooleanString(p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ContainedTile])

		if fFlagLuaAppUsePrevalidatedVideoGamePlayability then
			v22 = parseBooleanString(p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HasPrevalidatedVideoGamePlayability])
		end

		if fFlagLuaAppContinueSortInstantPlay then
			v23 = parseBooleanString(p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableInstantPlay])

			v24 = p2.props.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.InstantPlayTreatment]
		end
	end

	local v28 = fFlagLuaAppCompositionAlways and true or p2.props[module6.key].appCompositionEnabled

	local v29 = appPage2 == appPage.Games or appPage2 == appPage.Home
	local v30

	if formFactor2 == formFactor.COMPACT then
		v30 = GAME_CAROUSEL_SIDE_COMPACT_PADDING
	else
		v30 = GAME_CAROUSEL_SIDE_WIDE_PADDING
	end

	local createElement = module.createElement

	if not fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
		v7 = nil
	end

	local v33 = if v29 then v29 else appPage2 == appPage.Games and v5
	local v32 = {}
	v32.gameSortId = sortName
	v32.personalizedRecommendationsSurfaceKey = v7
	v32.sortIndex = sortIndex
	v32.pageContext = appPage2
	v32.scrollViewPositionChangedSignal = scrollViewPositionChangedSignal
	v32.friendFooterEnabled = true
	v32.isHoverSupportEnabled = v33
	v32.gridSupportAllowed = v29
	v32.useGridTiles = v5
	v32.playerCountStyle = v13
	v32.isSponsoredFooterAllowed = v15
	v32.componentType = v8
	v32.linkPath = v9
	v32.subtitleLinkPath = v10
	v32.ampUpsellFeatureName = v11
	v32.ampUpsellNamespace = v12
	v32.refreshFeed = p2.props[module6.key].refreshFeed
	v32.hideSeeAll = v16
	v32.gameTileLayoutType = v6
	v32.infoText = v17
	v32.endTimestamp = v18
	v32.countdownString = v19
	v32.startRow = feedItemStartRow
	v32.playButtonStyle = v14

	if v28 then
		v30 = nil
	end

	v32.sideMargin = v30
	v32.appCompositionEnabled = v28
	v32.backgroundMuralUrl = v20

	if not fFlagLuaAppHeaderButtonText then
		v21 = nil
	end

	v32.headerButtonText = v21
	v32.shouldHideTileMetadata = v25
	v32.shouldHideTileTitle = v26
	v32.containedTile = v27
	v32.shouldUseFrameBoundsForImpressions = appPage2 == appPage.SearchLandingPage
	local v34

	if not (v28 or appPage2 ~= appPage.SearchLandingPage) then
		v34 = { sideMargin = 0 }
		local v35 = if formFactor2 == formFactor.COMPACT then GAME_CAROUSEL_SIDE_COMPACT_PADDING else module7
		v34.sideMargin = v35
	end

	v32.layoutOverrides = v34

	v32.numUpdatesToDelayImpressions = fIntLuaAppDelayImpressionsMaxUpdates
	v32.selectionOrderBase = p2.props[module6.key].selectionOrderBase
	v32.defaultContainerSize = p2.props[module6.key].defaultContainerSize

	if not fFlagLuaAppUsePrevalidatedVideoGamePlayability then
		v22 = nil
	end

	v32.hasPrevalidatedVideoGamePlayability = v22

	v32.videoPlaybackContext = p2.props[module6.key].videoPlaybackContext

	if not fFlagLuaAppContinueSortInstantPlay then
		v23 = nil
	end

	v32.enableInstantPlay = v23

	if not fFlagLuaAppContinueSortInstantPlay then
		v24 = nil
	end

	v32.instantPlayTreatment = v24
	return createElement(module5, v32)
end

return (module2.connect(function(data, p2)
	local appPage2 = p2[module6.key].appPage

	local v5 = nil

	if p2.isOmni then
		assert(appPage2 == appPage.Home, "Omni only on Home Page")
		local omniRecommendation = data.OmniRecommendations[appPage2]
		local v6 = (omniRecommendation and omniRecommendation.sorts or {})[p2.sortIndex]

		if v6 and v6.topicId then
			v5 = tostring(v6.topicId)
		end
	else
		local v6 = nil

		if appPage2 == appPage.Home then
			v6 = gameSortGroups.HomeGames
		elseif appPage2 == appPage.Games then
			v6 = gameSortGroups.Games
		elseif appPage2 == appPage.SearchLandingPage then
			v6 = gameSortGroups.SearchLandingPage
		else
			mutedError("Unsupported page for GameCarouselFeedItem data: " .. tostring(appPage2))
		end

		v5 = data.GameSortGroups[v6].sorts[p2.sortIndex]
	end

	return { sortName = v5, formFactor = data.FormFactor }
end)(extended))
