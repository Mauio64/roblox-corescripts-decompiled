local GuiService = game:GetService("GuiService")

local module = require("@luauforge/bundled/dFe")
local module2 = require("@luauforge/bundled/dIE")
local module3 = require("@luauforge/bundled/dDj")
local useSelector = require("@luauforge/bundled/dFB").Hooks.RoactRodux.useSelector
local formFactor = require("@luauforge/bundled/dFu").Enums.FormFactor
local appPage = require("@luauforge/bundled/dEt").AppPage
local parseBooleanString = require("@luauforge/bundled/dDP").parseBooleanString
require("@luauforge/bundled/dFE")
local gameCollectionGrid = require("@luauforge/bundled/dFE").GameCollectionGrid
local gameCollectionItemBuilder = require("@luauforge/bundled/dFE").GameCollectionItemBuilder
local gameCollectionItemTypes = require("@luauforge/bundled/dFE").GameCollectionItemTypes
local placeholderGameGrid = require("@luauforge/bundled/dFE").PlaceholderGameGrid
local module4 = require("@luauforge/bundled/dFx")
local module5 = require("@luauforge/bundled/dDt")
local omniFeedConstants = module5.OmniFeedConstants
local omniFeedTypes = module5.OmniFeedTypes
require("@luauforge/bundled/dEr")
local getGameTileCollectionItemSize = require("@luauforge/bundled/dEr").getGameTileCollectionItemSize
local topicContentsReducer = require("@luauforge/bundled/dDy").TopicContentsReducer
local getSduiFeedStore = require("@luauforge/bundled/dEz").getSduiFeedStore
local module6 = require("@luauforge/bundled/dIF")
local module7 = require("@luauforge/bundled/dIG")
local module8 = require("@luauforge/bundled/dDw")
local default = module8.default
local discoveryEventErrorLogger = require("@luauforge/bundled/dDP").DiscoveryEventErrorLogger
local apportioningDiagnosticTelemetry = require("@luauforge/bundled/dDP").ApportioningDiagnosticTelemetry
local showMoreClickEvent = require("@luauforge/bundled/dDu").Events.showMoreClickEvent

local module9 = require("@luauforge/bundled/dIx")

local module10 = require("@luauforge/bundled/dIH")
local module11 = require("@luauforge/bundled/dIz")
local module12 = require("@luauforge/bundled/dFm")
local chipSize = module12.Enums.ChipSize
local chipVariant = module12.Enums.ChipVariant
local iconName = module12.Enums.IconName
local useLocalization = require("@luauforge/bundled/dEV").Hooks.useLocalization
local useAppPolicy = require("@luauforge/bundled/dET").useAppPolicy

local module13 = require("@luauforge/bundled/dDQ")
local fIntGameGridFlexFeedItemTileNumPerFeed = module13.FIntGameGridFlexFeedItemTileNumPerFeed
local fIntLuaAppDelayImpressionsMaxUpdates = module13.FIntLuaAppDelayImpressionsMaxUpdates
local fFlagLuaAppRfySignalApportioning = require("@luauforge/bundled/dDQ").FFlagLuaAppRfySignalApportioning
local fFlagLuaAppRfySignalApportioningIxp = require("@luauforge/bundled/dDQ").FFlagLuaAppRfySignalApportioningIxp

local fFlagLuaAppFixHomeGridPlaceholderFlowIssues = require("@luauforge/bundled/dDQ").FFlagLuaAppFixHomeGridPlaceholderFlowIssues
local defineFastFlag = game:DefineFastFlag("LuaAppAddPlaceholderRecoveryCounter", false)
local fFlagLuaAppEnableReportExperience = require("@luauforge/bundled/dDQ").FFlagLuaAppEnableReportExperience

local fFlagLuaAppAddRequestIdToRfySignalApportioning = require("@luauforge/bundled/dDQ").FFlagLuaAppAddRequestIdToRfySignalApportioning
local fFlagLuaAppCompositionAlways = require("@luauforge/bundled/dDQ").FFlagLuaAppCompositionAlways
local fFlagLuaAppRfyRevealRows = require("@luauforge/bundled/dDQ").FFlagLuaAppRfyRevealRows
local fFlagLuaAppEnableNxMRoduxApportioning = require("@luauforge/bundled/dDQ").FFlagLuaAppEnableNxMRoduxApportioning

local fFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require("@luauforge/bundled/dDQ").FFlagLuaAppEnableOneByTwoTileFunnelTelemetry

local fFlagLuaAppEnableNxMApportioningExtraLogging = require("@luauforge/bundled/dDQ").FFlagLuaAppEnableNxMApportioningExtraLogging
local fFlagLuaAppSortHeaderAnchorTag = module13.FFlagLuaAppSortHeaderAnchorTag
local fIntLuaAppGameGridRevealMoreButtonGapPx = module13.FIntLuaAppGameGridRevealMoreButtonGapPx

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = module13.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local GAME_CAROUSEL_SIDE_COMPACT_PADDING = module5.Constants.GAME_CAROUSEL_SIDE_COMPACT_PADDING
local GAME_CAROUSEL_SIDE_WIDE_PADDING = module5.Constants.GAME_CAROUSEL_SIDE_WIDE_PADDING

local v5 = {}
local v6 = if fFlagLuaAppRfySignalApportioning then false else nil
local v7 = if fFlagLuaAppRfySignalApportioning then false else nil
local fn, fn2, fn3

if fFlagLuaAppRfyRevealRows or fFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
	fn = function(value)
		if type(value) ~= "number" then
			value = tonumber(value)
		end

		if not value then
			return nil
		end

		local v8 = math.floor(value)

		if v8 == value and not (v8 <= 0) then
			return v8
		end

		return nil
	end

	fn2 = function(p2, p3)
		if not (p2 and p3) then
			return nil, false
		end

		local v8 = p2 - p3 + 1

		if v8 <= 0 then
			return nil, true
		end

		return v8, false
	end

	fn3 = function(items, p2, p3): boolean
		local v8 = nil

		for k, item in items do
			if item.treatmentType == omniFeedTypes.HomeGameGrid and item.topicId == p3 then
				v8 = k
			end
		end

		return v8 == p2
	end
else
	fn = nil
	fn2 = nil
	fn3 = nil
end

return function(data)
	local verticalScrollingFrameRef = data[module11.key].verticalScrollingFrameRef
	local v8

	if fFlagLuaAppEnableReportExperience then
		v8 = useAppPolicy(function(p2)
			return p2.getGameReportingDisabled()
		end)
	end

	local v9 = nil

	local v10 = "Narrow"

	local v11 = nil
	local v12 = nil
	local v13 = nil
	local v14 = nil
	local v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27

	if data.topicLayoutData then
		v15 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ComponentType]

		if v15 then
			v10 = v15 == omniFeedConstants.ComponentTypeDataKeys.EventTile and "Event"
				or v15 == omniFeedConstants.ComponentTypeDataKeys.GridTile and "Wide"
				or v10

			v9 = v10 == "Wide" or v10 == "Event"
		end

		v16 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PlayerCountStyle]

		v17 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PlayButtonStyle]

		v18 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HideTileMetadata])

		v19 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.HideTileTitle])

		v20 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.ContainedTile])
		v21 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableExplicitFeedback])

		if fFlagLuaAppRfySignalApportioningIxp then
			v22 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableSignalApportioning])
		end

		v23 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.SponsoredUserCohort]
		v24 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableSponsoredFeedback])

		v25 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableReportAd])

		if fFlagLuaAppEnableReportExperience then
			v26 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.EnableReportExperience])
		end

		v27 = parseBooleanString(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.IsSponsoredRatingFooterAllowed])

		if fFlagLuaAppRfyRevealRows then
			v11 = fn(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.InitialFeedVisibleRows])

			v12 = fn(data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.VisibleRowsPerReveal])
		end

		if fFlagLuaAppSortHeaderAnchorTag then
			v13 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.SortHeaderAnchorTag]
		end

		if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint and data.topicLayoutData then
			local v28 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.PersonalizedRecommendationsSurfaceKey]

			if typeof(v28) == "string" and v28 ~= "" then
				v14 = v28
			end
		end
	end

	local v28 = if fFlagLuaAppEnableReportExperience then v26 and not v8 else nil
	local v29

	if data.topicLayoutData then
		local v30 = data.topicLayoutData[omniFeedConstants.TopicLayoutDataKeys.IsSponsoredFooterAllowed]
		v29 = not (v30 == nil) and v30 == "true"
	end

	local v30 = fFlagLuaAppRfySignalApportioning and (not fFlagLuaAppRfySignalApportioningIxp or v22)
	local appPage2 = data[module11.key].appPage

	local v31 = fFlagLuaAppCompositionAlways and true or data[module11.key].appCompositionEnabled
	assert(appPage2 == appPage.Home, "component only supports the Home Page")
	local feedItemStartRow = data[module11.key].feedItemStartRow
	local topicId = data.topicId
	local feedItemPosition = data[module11.key].feedItemPosition
	local sortIndex = data.sortIndex
	local topicName = data.topicName or ""
	local v32 = data.numberOfRows

	local sduiContext = if fFlagLuaAppRfySignalApportioning then data[module11.key].sduiContext else nil

	local gameTileCollectionItemSize = getGameTileCollectionItemSize(v10)
	local v33 = module4.useCollectionLayout(gameTileCollectionItemSize)

	local v34 = if fFlagLuaAppRfySignalApportioning then getSduiFeedStore(appPage2) else nil

	local setState = nil
	local state

	if fFlagLuaAppCompositionAlways then
		state = nil
	elseif fFlagLuaAppRfySignalApportioning then
		local v35 = module.useCallback(function(p2)
			return sduiContext.getPageLayoutConfig(gameTileCollectionItemSize)(p2).numColumns
		end, { gameTileCollectionItemSize, sduiContext.getPageLayoutConfig })
		state = module7.useSignalState(v35)
	else
		state, setState = module.useState(1)
	end

	if v31 then
		state = v33.itemsPerRow
	end

	local v35, v36

	if fFlagLuaAppRfyRevealRows then
		v35, v36 = fn2(v11, feedItemStartRow)
	else
		v35 = nil
		v36 = nil
	end

	local state2, v37, ref, v38, v39, v40

	if fFlagLuaAppRfyRevealRows then
		local setState2
		state2, setState2 = module.useState(v35)
		v37 = setState2
		ref = module.useRef(nil)

		v38 = module2.useMostRecentFocusBehavior(ref)
		v39 = module2.useFocusGuiObject()

		module.useEffect(function()
			v37(v35)
		end, { v35, data.topicId, data.sortIndex, data.recommendationsRequestId })

		v40 = useLocalization({
			showMoreButtonText = "CommonUI.Controls.Action.ShowMore"
		})
	else
		state2 = nil
		ref = nil
		v39 = nil
		v37 = nil
	end

	local v41 = useSelector(function(p2)
		return p2.FormFactor
	end)

	local v42 = useSelector(function(p2)
		return p2.Personalization[topicContentsReducer.key]
	end)

	local v43 = useSelector(function(p2)
		local omniRecommendation = p2.OmniRecommendations[appPage2]

		if omniRecommendation then
			return omniRecommendation.sorts
		end

		return {}
	end)
	local v44, v45

	if fFlagLuaAppRfyRevealRows then
		v44 = v35 ~= nil and v12 ~= nil

		v45 = if v44 then fn3(v43, data.sortIndex, data.topicId) else nil

		module.useEffect(function()
			if v44 and not v45 then
				discoveryEventErrorLogger.reportError(
					"HomeGameGridRevealRowsConfiguredBeforeLastGrid",
					"Reveal row fields are only supported on the last HomeGameGrid sort for the topic",
					{ topicId = data.topicId, sortIndex = data.sortIndex }
				)
			end
		end, { v44, v45, data.topicId, data.sortIndex })

		module.useEffect(function()
			if v36 then
				discoveryEventErrorLogger.reportError(
					"HomeGameGridRevealRowsInvalidFeedThreshold",
					"Unable to apply the feed row reveal threshold because its value or grid start row was invalid",
					{
						topicId = data.topicId,
						sortIndex = data.sortIndex,
						startRow = feedItemStartRow,
						initialFeedVisibleRows = v11
					}
				)
			end
		end, { v36, v11, feedItemStartRow, data.topicId, data.sortIndex })
	else
		v44 = nil
		v45 = nil
	end

	local v46

	if v32 and v32 > 0 then
		v46 = v32
	else
		v46 = math.floor(fIntGameGridFlexFeedItemTileNumPerFeed / state)
	end

	local v47

	if fFlagLuaAppRfySignalApportioning and not fFlagLuaAppRfySignalApportioningIxp then
		v47 = nil
	else
		local topicId2 = data.topicId

		local entries = v42 and v42[topicId] and v42[topicId].entries or v5
		local v50

		if fFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
			v50 = fn3(v43, data.sortIndex, data.topicId)
		end

		v47 = module10(topicId2, feedItemPosition, state, v46, entries, v50)
	end

	local v48

	if fFlagLuaAppRfySignalApportioning then
		local v49 = v46 or 99999
		local v50 = v49 == -1 and 99999 or v49

		local useEffect = module.useEffect
		local function fn4()
			local v51 = state * v50
			local updateApportioningCapacity = v34.updateApportioningCapacity
			local topicId2 = data.topicId
			local sortIndex2 = data.sortIndex

			local v52 = if fFlagLuaAppAddRequestIdToRfySignalApportioning then data.recommendationsRequestId else nil
			updateApportioningCapacity(topicId2, sortIndex2, v51, v52)
		end

		local topicId2 = data.topicId
		local sortIndex2 = data.sortIndex

		local v54 = if fFlagLuaAppAddRequestIdToRfySignalApportioning then data.recommendationsRequestId else nil
		useEffect(fn4, { state, v50, topicId2, sortIndex2, v34, v54 })

		local useMemo = module.useMemo
		local function fn5()
			return module6.createComputed(function(p2)
				local getApportionedItems = v34.getApportionedItems
				local topicId3 = data.topicId
				local sortIndex3 = data.sortIndex
				local v55

				if fFlagLuaAppAddRequestIdToRfySignalApportioning then
					v55 = data.recommendationsRequestId
				end

				local v56 = getApportionedItems(topicId3, sortIndex3, v55)(p2)

				if not v56 then
					return nil
				end

				local getSingleGridApportioningMetadata = v34.getSingleGridApportioningMetadata
				local topicId4 = data.topicId
				local sortIndex4 = data.sortIndex
				local v57

				if fFlagLuaAppAddRequestIdToRfySignalApportioning then
					v57 = data.recommendationsRequestId
				end

				local v58 = getSingleGridApportioningMetadata(topicId4, sortIndex4, v57)(p2)

				local startingItemIndex = v58 and v58.startingItemIndex

				if not startingItemIndex and #v56 > 0 then
					discoveryEventErrorLogger.reportError(
						"HomeGameGridRenderingWithMissingStartingItemIndex",
						"Starting item index not found in apportioning data for topicId {props.topicId} and sortIndex {props.sortIndex}, defaulting to 1",
						{ topicId = data.topicId, sortIndex = data.sortIndex }
					)
				end

				local result = {}

				for k, v59 in v56 do
					table.insert(result, (module3.Dictionary.join(v59, {
						topicContentsIndex = (startingItemIndex or 1) + k - 1
					})))
				end

				return result
			end)
		end

		local topicId3 = data.topicId
		local sortIndex3 = data.sortIndex
		local v56 = if fFlagLuaAppAddRequestIdToRfySignalApportioning then data.recommendationsRequestId else nil
		local v57 = useMemo(fn5, { v34, topicId3, sortIndex3, v56 })

		v48 = module7.useSignalState(v57)
	end

	local v49

	if fFlagLuaAppRfySignalApportioning and not fFlagLuaAppRfySignalApportioningIxp then
		v49 = nil
	else
		local function fn4()
			local v50 = if topicId then v42 and v42[topicId] or nil else nil

			local entries = v50 and v50.entries or {}

			if v50 and v50.hasMoreRows then
				warn(`HomeGameGridFlexFeedItem may need to fetch more metadata for topicId {topicId}`)
			end

			if fFlagLuaAppEnableNxMRoduxApportioning then
				local layout = v47 and v47.layout

				if not layout then
					return {}
				end

				local firstIndex = v47 and v47.firstIndex or 1
				local count = 0
				local result = {}

				for i = 1, #layout do
					local v51 = layout[i]

					if not v51 then
						continue
					end

					for j = 1, state do
						local v52 = v51[j]

						if not (v52 and v52 > 0) then
							continue
						end

						local entry = entries[v52]

						if entry then
							result[v52] = module3.Dictionary.join(entry, {
								topicContentsIndex = firstIndex + count
							})
						end

						count += 1
					end
				end

				return result
			else
				local result = {}
				local firstIndex = v47 and v47.firstIndex or 1
				local entryIndices = v47 and v47.entryIndices

				if not entryIndices then
					return result
				end

				for i, entryIndice in ipairs(entryIndices) do
					local entry = entries[entryIndice]

					if entry then
						table.insert(result, module3.Dictionary.join(entry, {
							topicContentsIndex = firstIndex + i - 1
						}))
					end
				end

				return result
			end
		end

		v49 = module.useMemo(fn4, {
			topicId,
			v42,
			v43,
			v47,
			if fFlagLuaAppEnableNxMRoduxApportioning then state else nil
		})
	end

	if v30 then
		v49 = v48
	end

	local useMemo = module.useMemo
	local function fn4()
		if not v49 then
			return v49
		end

		local v50 = {}
		local twoByOneTiles = {}

		if not fFlagLuaAppEnableNxMRoduxApportioning then
			for k, v51 in v49 do
				if v51.componentType ~= gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile then
					continue
				end

				v50[k] = {
					colSpan = 2,
					rowSpan = 1,
					alignmentType = v51.alignmentType,
					minRowPadding = tonumber(v51.minRowPadding) or 0
				}

				twoByOneTiles[k] = gameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
			end
		end

		local buildCollectionEntries = gameCollectionItemBuilder.BuildCollectionEntries

		if fFlagLuaAppEnableNxMRoduxApportioning then
			v50 = nil
		end

		if fFlagLuaAppEnableNxMRoduxApportioning then
			twoByOneTiles = nil
		end

		local v57 = if fFlagLuaAppEnableNxMRoduxApportioning and not v30 then v47 and v47.layout or nil else nil
		return buildCollectionEntries(
			v49,
			state,
			v50,
			twoByOneTiles,
			nil,
			appPage2,
			sortIndex,
			topicId,
			v57
		)
	end

	local v52 = if fFlagLuaAppEnableNxMRoduxApportioning then v30 else nil
	local v53 = if fFlagLuaAppEnableNxMRoduxApportioning and not v30 then v47 else nil
	local v54 = useMemo(fn4, { v49, state, appPage2, sortIndex, topicId, v52, v53 })
	local v55

	if v30 and v54 or not v30 and v47 then
		if fFlagLuaAppEnableNxMRoduxApportioning and not v30 and v47 and v47.layout then
			v55 = #v47.layout
		else
			v55 = math.ceil(#v54 / state)
		end
	else
		v55 = nil
	end

	if fFlagLuaAppEnableNxMApportioningExtraLogging then
		module.useMemo(function(): nil
			if not (v30 and v54) and (v30 or not v47) then
				return nil
			end

			local v56 = v47 and v47.layout and #v47.layout or -1
			local v57 = v54 and #v54 or -1

			local v58 = not (state and state > 0 and v54) and -1 or math.ceil(v57 / state)

			local log = apportioningDiagnosticTelemetry.log
			local v60 = {
				layoutRowCount = v56,
				newContentCount = v57,
				ceilFormula = v58,
				itemsPerRow = state,
				usedLayoutBranch = 0,
				isSignalApportioningEnabled = 0,
				topicId = 0,
				sortIndex = 0,
				nxmApportioningFlagValue = 0
			}

			local v61 = fFlagLuaAppEnableNxMRoduxApportioning and not v30

			if v61 then
				v61 = not (v47 == nil) and v47.layout ~= nil
			end

			v60.usedLayoutBranch = v61

			v60.isSignalApportioningEnabled = v30
			v60.topicId = topicId
			v60.sortIndex = sortIndex
			v60.nxmApportioningFlagValue = fFlagLuaAppEnableNxMRoduxApportioning
			log("ActualNumberOfRowsComputed", v60)

			return nil
		end, { v54, v47, state, v30, topicId, sortIndex })
	end

	local v56, v57, v58, v59

	if fFlagLuaAppRfyRevealRows then
		v56 = v44 and v45

		if v56 then
			v56 = not (v55 == nil) and state2 ~= nil
		end

		v57 = if v56 then math.min(state2, v55) else v55

		v58 = v56 and v57 < v55

		v59 = module.useCallback(function()
			if state2 == nil or v55 == nil or v12 == nil then
				discoveryEventErrorLogger.reportError(
					"HomeGameGridRevealMoreMissingRowData",
					"Unable to reveal more HomeGameGrid rows because row data was missing",
					{
						topicId = data.topicId,
						sortIndex = data.sortIndex,
						hasVisibleRows = state2 ~= nil,
						hasActualNumberOfRows = v55 ~= nil,
						hasVisibleRowsPerReveal = v12 ~= nil
					}
				)

				return
			end

			local v61 = math.min(state2 + v12, v55)

			if GuiService.SelectedCoreObject ~= nil then
				local current = ref.current

				if current and v39 then
					v39(current)
				end
			end

			v37(v61)

			showMoreClickEvent(appPage2, {
				topicId = data.topicId,
				sortIndex = data.sortIndex,
				previousVisibleRows = state2,
				newVisibleRows = v61,
				totalNumberOfRows = v55,
				visibleRowsPerReveal = v12
			})
		end, { state2, v55, v12, data.topicId, data.sortIndex, appPage2, v39 })
	end

	local v62

	if fFlagLuaAppFixHomeGridPlaceholderFlowIssues then
		v62 = (if fFlagLuaAppRfyRevealRows then v57 else v55) or -1
	else
		v62 = if fFlagLuaAppRfyRevealRows then v57 else v55
	end

	module9(appPage2, nil, feedItemPosition, v62)

	if v30 and not v54 or not (#v54 > 0) then
		if v30 and v54 == nil or not v30 and v47 == nil then
			if fFlagLuaAppRfySignalApportioning and not v7 then
				default:logRobloxTelemetryCounter({
					eventName = "HomeGameGridReturnedPlaceholder",
					backends = { module8.TelemetryBackends.Counter }
				}, 1, {
					experimentTreatment = v22 == true and "signal_apportioning_treatment" or v22 == false and "control" or "not_in_experiment"
				})

				v7 = true
			end

			local createElement = module.createElement

			if v31 then
				setState = nil
			end

			local v65

			if not v31 then
				if v41 == formFactor.COMPACT then
					v65 = GAME_CAROUSEL_SIDE_COMPACT_PADDING
				else
					v65 = GAME_CAROUSEL_SIDE_WIDE_PADDING
				end
			end

			return createElement(placeholderGameGrid, {
				title = topicName,
				onItemsPerRowChanged = setState,
				appCompositionEnabled = v31,
				useGridTiles = v9,
				componentType = v15,
				gameTileLayoutType = v10,
				gridSupportAllowed = true,
				isHoverSupportEnabled = true,
				numRows = v46,
				sideMargin = v65,
				verticalScrollingFrameRef = verticalScrollingFrameRef,
				shouldHideTileMetadata = v18,
				shouldHideTileTitle = v19,
				containedTile = v20
			})
		end

		if fFlagLuaAppRfySignalApportioning and not v6 then
			default:logRobloxTelemetryCounter({
				eventName = "HomeGameGridReturnedNil",
				backends = { module8.TelemetryBackends.Counter }
			}, 1, {
				experimentTreatment = v22 == true and "signal_apportioning_treatment" or v22 == false and "control" or "not_in_experiment"
			})

			v6 = true
		end

		return nil
	else
		if fFlagLuaAppRfySignalApportioning and v6 then
			default:logRobloxTelemetryCounter({
				eventName = "HomeGameGridReturnedGridAfterNil",
				backends = { module8.TelemetryBackends.Counter }
			}, 1, {
				experimentTreatment = v22 == true and "signal_apportioning_treatment" or v22 == false and "control" or "not_in_experiment"
			})

			v6 = false
		end

		if defineFastFlag and v7 then
			default:logRobloxTelemetryCounter({
				eventName = "HomeGameGridReturnedGridAfterPlaceholder",
				backends = { module8.TelemetryBackends.Counter }
			}, 1, {
				experimentTreatment = v22 == true and "signal_apportioning_treatment" or v22 == false and "control" or "not_in_experiment"
			})

			v7 = false
		end

		local createElement = module.createElement
		local v64 = {}
		v64.entries = v54
		v64.title = topicName
		v64.friendFooterEnabled = true
		v64.sortIndex = sortIndex
		v64.gameSortId = topicId
		v64.pageContext = appPage2
		v64.scrollViewPositionChangedSignal = data[module11.key].scrollViewPositionChangedSignal

		if v31 then
			setState = nil
		end

		v64.onItemsPerRowChanged = setState
		v64.useGridTiles = v9
		v64.playerCountStyle = v16
		v64.isSponsoredFooterAllowed = v29
		v64.componentType = v15
		v64.gameTileLayoutType = v10
		v64.gridSupportAllowed = true
		v64.isHoverSupportEnabled = true
		v64.verticalScrollingFrameRef = verticalScrollingFrameRef
		v64.gridContainerRef = v38
		v64.startRow = feedItemStartRow
		v64.LayoutOrder = fFlagLuaAppRfyRevealRows and v56 and 1 or nil
		v64.ZIndex = fFlagLuaAppRfyRevealRows and v56 and 2 or nil

		if fFlagLuaAppRfyRevealRows and v56 then
			v32 = v57
		elseif not (v32 and v32 > 0) then
			v32 = nil
		end

		v64.maxNumRows = v32

		v64.playButtonStyle = v17
		local v65

		if not v31 then
			if v41 == formFactor.COMPACT then
				v65 = GAME_CAROUSEL_SIDE_COMPACT_PADDING
			else
				v65 = GAME_CAROUSEL_SIDE_WIDE_PADDING
			end
		end

		v64.sideMargin = v65

		v64.appCompositionEnabled = v31
		v64.shouldHideTileMetadata = v18
		v64.shouldHideTileTitle = v19
		v64.containedTile = v20
		v64.numUpdatesToDelayImpressions = fIntLuaAppDelayImpressionsMaxUpdates
		v64.selectionOrderBase = data[module11.key].selectionOrderBase
		v64.enableExplicitFeedback = v21
		v64.sponsoredUserCohort = v23
		v64.enableSponsoredFeedback = v24
		v64.enableReportAd = v25

		if not fFlagLuaAppEnableReportExperience then
			v28 = nil
		end

		v64.enableReportExperience = v28
		v64.isSponsoredRatingFooterAllowed = v27
		v64.videoPlaybackContext = data[module11.key].videoPlaybackContext

		if not fFlagLuaAppSortHeaderAnchorTag then
			v13 = nil
		end

		v64.headerTag = v13

		if not fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
			v14 = nil
		end

		v64.personalizedRecommendationsSurfaceKey = v14
		local element = createElement(gameCollectionGrid, v64)

		if not (fFlagLuaAppRfyRevealRows and v56) then
			return element
		end

		local createElement2 = module.createElement
		local v67 = {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1
		}

		local v68 = {
			UIListLayout = module.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, fIntLuaAppGameGridRevealMoreButtonGapPx)
			}),
			GameGrid = element,
			RevealMoreButton = 0
		}

		local v69 = if v58 then module.createElement(
			module12.View,
			{
				tag = "row align-y-center gap-xsmall size-full-0 auto-y",
				LayoutOrder = 2,
				ZIndex = 1
			},
			{
				LeadingLine = module.createElement(module12.View, {
					tag = "grow",
					LayoutOrder = 1
				}, {
					Divider = module.createElement(module12.Divider)
				}),
				ButtonOutline = module.createElement(
					module12.View,
					{ tag = "auto-xy stroke-default radius-circle", LayoutOrder = 2 },
					{
						Chip = module.createElement(module12.Chip, {
							text = v40.showMoreButtonText,
							trailing = iconName.ChevronLargeDown,
							size = chipSize.Large,
							variant = chipVariant.Utility,
							onActivated = v59
						})
					}
				),
				TrailingLine = module.createElement(module12.View, {
					tag = "grow",
					LayoutOrder = 3
				}, {
					Divider = module.createElement(module12.Divider)
				})
			}
		) else nil
		v68.RevealMoreButton = v69
		return createElement2("Frame", v67, v68)
	end
end
