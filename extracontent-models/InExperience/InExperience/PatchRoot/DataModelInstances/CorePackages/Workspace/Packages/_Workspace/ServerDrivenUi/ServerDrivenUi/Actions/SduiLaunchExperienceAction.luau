local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local Cryo = require(parent.Cryo)
local GameLaunch = require(parent.GameLaunch)
local LaunchGame = GameLaunch.LaunchGame
local SharedFlags = require(parent.SharedFlags)
local FFlagDeferInExperienceRbxmDownload = SharedFlags.FFlagDeferInExperienceRbxmDownload
local SduiSharedContent = require(parent.SduiSharedContent)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppFixLaunchGameSourceParam = SharedFlags2.FFlagLuaAppFixLaunchGameSourceParam

local SharedFlags3 = require(parent.SharedFlags)
local FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch = SharedFlags3.FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch
local SharedFlags4 = require(parent.SharedFlags)
local FFlagSduiActionsInheritPageSource = SharedFlags4.FFlagSduiActionsInheritPageSource
local sduiReportGamePlayIntent = SduiSharedContent.sduiReportGamePlayIntent
local GamePlayButton = require(parent.GamePlayButton)
local LaunchUnlessNotPlayable = GamePlayButton.LaunchUnlessNotPlayable

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local executeAction = SduiCoreSystem.executeAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

local LaunchExperience = SduiActionType.LaunchExperience

local function launchExperience(placeId: string, universeId: string?, p: string?, p2, analyticsContext, sduiContext)
	sduiReportGamePlayIntent({
		sduiContext = sduiContext,
		analyticsContext = analyticsContext,
		universeId = tostring(universeId or ""),
		placeId = placeId
	})

	if FFlagLuaAppFixLaunchGameSourceParam then
		LaunchGame(placeId, nil, p2, nil, p)
	else
		LaunchGame(placeId, p, p2, nil)
	end
end

return function(p, analyticsContext, sduiContext, _)
	local actionParams

	if p then
		actionParams = p.actionParams or nil
	else
		actionParams = nil
	end

	if actionParams == nil then
		sduiContext.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = LaunchExperience, message = "Missing actionParams" },
			sduiContext.appPage
		)
		return
	end

	assert(actionParams, "actionParams must exist")

	local placeId = actionParams.placeId

	if placeId == nil then
		sduiContext.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = LaunchExperience, message = "Missing placeId", propName = "placeId" },
			sduiContext.appPage
		)
		return
	end

	local universeId = actionParams.universeId
	local v = actionParams.launchSource

	if FFlagSduiActionsInheritPageSource and (v == nil or v == "") then
		local v2 = getActionTelemetryFieldValue(p, analyticsContext, "launchSource")

		if v2 == nil or v2 == "" then
			v2 = getActionTelemetryFieldValue(p, analyticsContext, "channel")
		end

		if v2 == nil or v2 == "" then
			v = nil
		else
			v = tostring(v2)
		end
	end

	local v2 = actionParams.experienceJoinData

	if FFlagDeferInExperienceRbxmDownload then
		v2 = Cryo.Dictionary.join(v2 or {}, { universeId = universeId })
	end

	if FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch then
		if actionParams.checkPlayabilityBeforeLaunch == true then
			local function launch() -- 2 equivalent calls inferred from this helper
				launchExperience(placeId, universeId, v, v2, analyticsContext, sduiContext)
			end

			if universeId == nil then
				sduiContext.dependencies.logger.reportError(
					SduiErrorType.InvalidActionParams,
					{
						name = LaunchExperience,
						message = "Missing universeId for checkPlayabilityBeforeLaunch",
						propName = "universeId"
					},
					sduiContext.appPage
				)
				launch() -- inferred equivalent call
			else
				local dependencies = sduiContext.dependencies

				if dependencies.networking == nil then
					dependencies.logger.reportError(
						SduiErrorType.GetNilDependencies,
						{
							name = LaunchExperience,
							message = "checkPlayabilityBeforeLaunch requires networking dependency"
						},
						sduiContext.appPage
					)
					launch() -- inferred equivalent call
				else
					local function openGameDetails()
						executeAction(
							{
								actionType = SduiActionType.OpenGameDetails,
								actionParams = actionParams
							},
							analyticsContext,
							sduiContext
						)
					end

					dependencies.dispatch(LaunchUnlessNotPlayable(
						dependencies.networking,
						tostring(universeId),
						launch,
						openGameDetails
					))
				end
			end
		else
			launchExperience(placeId, universeId, v, v2, analyticsContext, sduiContext)
		end
	else
		sduiReportGamePlayIntent({
			sduiContext = sduiContext,
			analyticsContext = analyticsContext,
			universeId = tostring(universeId or ""),
			placeId = placeId
		})

		if FFlagLuaAppFixLaunchGameSourceParam then
			LaunchGame(placeId, nil, v2, nil, v)
		else
			LaunchGame(placeId, v, v2, nil)
		end
	end
end
