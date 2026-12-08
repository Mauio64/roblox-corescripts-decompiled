local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iMA")
require("@luauforge/bundled/iMr")
local module4 = require("@luauforge/bundled/iMD")
local module5 = require("@luauforge/bundled/iMs")
local appPage = require("@luauforge/bundled/iME").AppPage
local navigateDown = require("@luauforge/bundled/iMF").Thunks.NavigateDown

local module6 = require("@luauforge/bundled/iMG")
local module7 = require("@luauforge/bundled/iMI")
local module8 = require("@luauforge/bundled/iMN")
local module9 = require("@luauforge/bundled/iMP")
local module10 = require("@luauforge/bundled/iMQ")
local module11 = require("@luauforge/bundled/iMS")
local module12 = require("@luauforge/bundled/iMT")
local module13 = require("@luauforge/bundled/iMU")
local module14 = require("@luauforge/bundled/iNf")
local module15 = require("@luauforge/bundled/iNl")

local useLocalization = module3.Hooks.useLocalization
local useAbbreviatedNumberLocalization = module3.Hooks.useAbbreviatedNumberLocalization

local view = module2.View
local text = module2.Text
local banner = module2.Banner
local button = module2.Button
local buttonVariant = module2.Enums.ButtonVariant
local fillBehavior = module2.Enums.FillBehavior
local iconName = module2.Enums.IconName

local groupHeader = module4.getGroupHeader()
local textKeys = module4.Common.TextKeys
local eventNames = groupHeader.EventNames
local useGroupsAnalytics = module4.Hooks.useGroupsAnalytics
local useMembersFollowersLabel = module4.Hooks.useMembersFollowersLabel

local fFlagSignalsNavP3Dispatch = module5.FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/iNk").NavigationCommands else nil

local fFlagEnableProfilePlatformDisabledActions = module5.FFlagEnableProfilePlatformDisabledActions
local module16 = require("@luauforge/bundled/iNo")

local module17 = require("@luauforge/bundled/iNp")

local module18 = require("@luauforge/bundled/iNq")
local module19 = require("@luauforge/bundled/iNr")
local module20 = require("@luauforge/bundled/iNi")
local disabledReasons = module20.DisabledReasons

local actions = module6.Actions
local states = module6.States

local v5 = {
	[actions.CancelJoinRequest] = textKeys.ActionCancelRequest,
	[actions.Configure] = textKeys.ActionConfigureGroup,
	[actions.Share] = "Feature.SocialShare.Action.Share",
	[actions.MakePrimary] = textKeys.ActionMakePrimary,
	[actions.RemovePrimary] = textKeys.ActionRemovePrimary,
	[actions.ClaimOwnership] = textKeys.ActionClaimOwnership,
	[actions.TransferGroup] = textKeys.LabelChangeOwner,
	[actions.Deactivate] = textKeys.ActionDeactivateGroup,
	[actions.Report] = "Feature.Catalog.Action.Report",
	joinGroup = textKeys.ActionJoinGroup,
	follow = textKeys.ActionFollow,
	leaveGroup = textKeys.ActionLeaveGroup,
	unfollow = textKeys.ActionUnfollow,
	locked = textKeys.LabelGroupLocked,
	deactivated = textKeys.LabelGroupDeactivated,
	restricted = textKeys.MessageGroupRestricted,
	rank = textKeys.HeadingRank,
	gracefulDegradationTitle = textKeys.MessageGracefulDegradationTitle,
	gracefulDegradationBody = textKeys.MessageGracefulDegradationCommunities,
	[disabledReasons.InsufficientVerificationLevelLow] = textKeys.DescriptionVerificationLow,
	[disabledReasons.InsufficientVerificationLevelMedium] = textKeys.DescriptionVerificationMedium,
	[disabledReasons.InsufficientVerificationLevelHigh] = textKeys.DescriptionVerificationHigh
}

local frozen = table.freeze({
	[disabledReasons.InsufficientVerificationLevelLow] = true,
	[disabledReasons.InsufficientVerificationLevelMedium] = true,
	[disabledReasons.InsufficientVerificationLevelHigh] = true
})

local v6 = {
	[actions.Configure] = "ConfigureCommunity",
	[actions.MakePrimary] = "MakePrimaryCommunity",
	[actions.RemovePrimary] = "RemovePrimaryCommunity",
	[actions.Leave] = "LeaveCommunity",
	[actions.ClaimOwnership] = "ClaimCommunityOwnership",
	[actions.TransferGroup] = "ChangeCommunityOwner",
	[actions.Deactivate] = "DeactivateGroup",
	[actions.Report] = "Report",
	[actions.Share] = "CopyLink"
}

local frozen2 = table.freeze({ GracefulDegradation = 1, Cover = 2, Body = 3 })

local frozen3 = table.freeze({
	Notice = 1,
	Identity = 2,
	Pills = 3,
	Description = 4,
	Actions = 5,
	DisabledReason = 6
})

local v7 = 64 + module10.EMBLEM_SIZE + 24

local function labelFor(p2, p3, data)
	if p2 == actions.Join then
		if p3 then
			return data.follow
		end

		return data.joinGroup
	end

	if p2 ~= actions.Leave then
		return data[p2]
	end

	if p3 then
		return data.unfollow
	end

	return data.leaveGroup
end

local function overflowMenuItemIdFor(p2, p3)
	if p2 == actions.Leave and p3 then
		return "Unfollow"
	end

	return v6[p2]
end

local function GroupHeaderView(props)
	local groupId = props.groupId or ""
	local state = module6.toState(props.state)
	local businessProfile = module6.isBusinessProfile(props.discoveryType)

	local v8 = state == states.Locked or state == states.Deactivated

	local v9 = module.useContext(groupHeader.FrameContext)
	assert(v9, "The Community header requires its community's page frame")
	local locationTab = v9.locationTab
	local enterFrom = v9.enterFrom

	local v10 = useGroupsAnalytics()
	local v11 = module2.Hooks.useTokens()
	local v12 = useLocalization(v5)
	local v13 = module19(props.joinDisabledReason)

	if not v13 then
		if props.joinDisabledReason and frozen[props.joinDisabledReason] then
			v13 = v12[props.joinDisabledReason]
		else
			v13 = nil
		end
	end

	local memberCount = tonumber(props.memberCount)
	local v15 = if memberCount and memberCount > 0 then memberCount else nil
	local v17 = useMembersFollowersLabel({
		hasSocialModules = not businessProfile,
		count = memberCount or 0,
		truncatedCount = useAbbreviatedNumberLocalization(v15),
		capitalize = true
	})

	local state2, setState = module.useState(0)
	local v18 = module.useCallback(function(p2)
		setState(p2.AbsoluteSize.X)
	end, {})

	local state3, setState2 = module.useState(0)
	local v19 = module.useCallback(function(p2)
		setState2(p2.AbsoluteSize.X)
	end, {})

	local state4, setState3 = module.useState(0)
	local v20 = module.useCallback(function(p2)
		setState3(p2.AbsoluteSize.X)
	end, {})

	local v21 = state2 > 0 and (state2 < 600 or state2 - v7 - state4 < 160)

	local v22 = module.useMemo(function()
		return HttpService:GenerateGUID(false)
	end, { groupId })

	local v23 = module.useCallback(function(p2, items)
		local v24 = {
			groupId = tonumber(groupId) or groupId,
			sessionId = v22,
			locationTab = locationTab,
			pageRoute = `/{locationTab}`
		}

		if items then
			for k, item in items do
				v24[k] = item
			end
		end

		v10.fireAnalyticsEvent(p2, v24)
	end, { v10, groupId, v22, locationTab })

	local v24 = module15({
		groupId = groupId,
		sduiContext = props.sduiContext,
		joinDisabledReason = props.joinDisabledReason,
		isBusinessProfile = businessProfile,
		name = props.name or "",
		frame = v9
	})

	local isBusy = v24.isBusy
	local runAction = v24.runAction

	local v25 = module.useCallback(function()
		v23(eventNames.GroupHeaderDetailsExpanded)
	end, { v23 })
	local v29 = module14({
		groupId = groupId,
		name = props.name,
		description = props.description,
		hasDescription = state ~= states.Restricted and not v8,
		sduiContext = props.sduiContext,
		onOpened = v25
	})

	local v30 = (state == states.Restricted or not props.buttons) and {} or props.buttons
	local children = {}
	local v31 = false

	for k, v32 in v30 do
		local v33

		if v32 == actions.Join then
			v33 = if businessProfile then v12.follow else v12.joinGroup
		elseif v32 == actions.Leave then
			v33 = if businessProfile then v12.unfollow else v12.leaveGroup
		else
			v33 = v12[v32]
		end

		if not (v33 and module13[v32]) then
			continue
		end

		local v34 = v32 == actions.Join
		local v35 = false
		local lockClosed = nil
		local function v36()
			runAction(v32, function()
				if v34 then
					local v37 = {}

					if enterFrom then
						v37.enterFrom = enterFrom
					end

					v23(eventNames.GroupHeaderJoinClicked, v37)
				elseif v32 == actions.Leave then
					local v37 = v32
					local v38 = {
						clickTargetId = v37 == actions.Leave and businessProfile and "Unfollow" or v6[v37]
					}
					v23(eventNames.GroupHeaderOverflowMenuItemClicked, v38)
				end
			end)
		end

		if v34 and props.joinDisabledReason and fFlagEnableProfilePlatformDisabledActions then
			if module16 and props.isVerificationRequiredToJoin and frozen[props.joinDisabledReason] then
				if module17 then
					lockClosed = iconName.LockClosed
				end

				v36 = v24.openVerificationModal
			else
				v31 = module18 and v13 ~= nil
				v35 = true
			end
		end

		local formatted = `Button{k}`
		local createElement = module.createElement

		local createElement2 = module.createElement

		local v41 = if v34 and not v35 then buttonVariant.Emphasis else buttonVariant.Standard
		local v42 = if v21 then fillBehavior.Fill else nil
		children[formatted] = createElement(view, {
			tag = {
				["radius-medium bg-surface-0"] = true,
				["row fill size-0-0 auto-y"] = v21,
				["auto-xy"] = not v21
			},
			LayoutOrder = k
		}, {
			Button = createElement2(button, {
				text = v33,
				icon = lockClosed,
				variant = v41,
				fillBehavior = v42,
				isDisabled = isBusy or v35,
				onActivated = v36,
				testId = `GroupHeader.Button.{v32}`
			})
		})
	end

	local v32 = {}

	for k, v33 in v8 and {} or props.menuItems or {} do
		local v34

		if v33 == actions.Join then
			v34 = if businessProfile then v12.follow else v12.joinGroup
		elseif v33 == actions.Leave then
			v34 = if businessProfile then v12.unfollow else v12.leaveGroup
		else
			v34 = v12[v33]
		end

		if v34 and module13[v33] then
			table.insert(v32, {
				id = v33,
				text = v34,
				onActivated = function()
					runAction(v33, function()
						local v35 = v33
						local v36 = {
							clickTargetId = v35 == actions.Leave and businessProfile and "Unfollow" or v6[v35]
						}
						v23(eventNames.GroupHeaderOverflowMenuItemClicked, v36)
					end)
				end
			})
		end
	end

	if #v32 > 0 then
		children.Menu = module.createElement(module7, {
			items = v32,
			isDisabled = isBusy,
			onOpened = function()
				v23(eventNames.GroupHeaderOverflowMenuOpened)
			end,
			layoutOrder = #v30 + 1,
			testId = `--groups-server-driven-ui-menu-overflow-header-{groupId}`
		})
	end

	local v33

	if next(children) ~= nil then
		local createElement = module.createElement
		local v35 = {
			tag = {
				["row gap-small size-full-0 auto-y"] = v21,
				["row align-y-center gap-small auto-xy"] = not v21
			},
			LayoutOrder = not v21 and 3 or frozen3.Actions,
			onAbsoluteSizeChanged = 0
		}

		if v21 then
			v20 = nil
		end

		v35.onAbsoluteSizeChanged = v20
		v33 = createElement(view, v35, children)
	end

	local coverPhotoId = tonumber(props.coverPhotoId)
	local ownerUserId

	if props.ownerUserId == nil or props.ownerUserId == "" or props.ownerUserId == 0 then
		ownerUserId = nil
	else
		ownerUserId = tostring(props.ownerUserId)
	end

	local dispatch = props.sduiContext.dependencies.dispatch
	local v34 = module.useCallback(function()
		local v35 = {
			name = appPage.ProfilePlatform,
			detail = ownerUserId,
			extraProps = { profileType = module20.ProfileTypes.User }
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v35))
		else
			dispatch(navigateDown(v35))
		end
	end, { ownerUserId, dispatch })
	local children2

	if state == states.Restricted then
		children2 = {
			Notice = module.createElement(text, {
				Text = v12.restricted,
				tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
				LayoutOrder = frozen3.Notice
			})
		}
	elseif v8 then
		children2 = { Notice = 0, Actions = 0 }
		local createElement = module.createElement
		local v37 = if state == states.Locked then v12.locked else v12.deactivated
		children2.Notice = createElement(text, {
			Text = v37,
			tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
			LayoutOrder = frozen3.Notice,
			testId = "GroupHeader.Notice"
		})

		children2.Actions = v33
	else
		children2 = {
			Identity = 0,
			Pills = 0,
			Description = 0,
			Actions = 0,
			DisabledReason = 0
		}
		local createElement = module.createElement
		local component = module10.Component
		local v35 = {
			groupId = groupId,
			name = props.name or "",
			isVerified = props.isVerified,
			ownerName = props.ownerName,
			ownerIsVerified = props.ownerIsVerified,
			onOwnerActivated = 0,
			actions = 0,
			layoutOrder = 0
		}

		if not ownerUserId then
			v34 = nil
		end

		v35.onOwnerActivated = v34
		v35.actions = if not v21 then v33 else nil
		v35.layoutOrder = frozen3.Identity
		children2.Identity = createElement(component, v35)

		local createElement2 = module.createElement

		if not memberCount then
			v17 = nil
		end

		local v39 = if not (businessProfile or not props.roleName) and props.roleName ~= "" then `{props.roleName} {v12.rank}` else nil
		children2.Pills = createElement2(module11, {
			membersLabel = v17,
			rankLabel = v39,
			layoutOrder = frozen3.Pills
		})

		children2.Description = module.createElement(module8, {
			text = props.description or "",
			hasMoreDetails = v29.hasMoreDetails,
			onMoreActivated = v29.openAboutDetails,
			layoutOrder = frozen3.Description
		})

		if not v21 then
			v33 = nil
		end

		children2.Actions = v33

		local v40 = if v31 then module.createElement(text, {
			Text = v13,
			tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-emphasis",
			LayoutOrder = frozen3.DisabledReason,
			testId = "GroupHeader.DisabledReason"
		}) else nil
		children2.DisabledReason = v40
	end

	local createElement = module.createElement
	local v36 = {
		tag = "col align-x-center size-full-0 auto-y",
		LayoutOrder = props.layoutOrder,
		testId = props.testId or "GroupHeader",
		onAbsoluteSizeChanged = v19
	}

	local v38 = if props.isGracefulDegradationEnabled then module.createElement(banner, {
		title = v12.gracefulDegradationTitle,
		description = v12.gracefulDegradationBody,
		LayoutOrder = frozen2.GracefulDegradation,
		testId = "GroupHeader.GracefulDegradation"
	}) else nil

	local v39 = if coverPhotoId then module.createElement(module9, {
		coverPhotoId = coverPhotoId,
		width = state3,
		layoutOrder = frozen2.Cover
	}) else nil
	local v37 = {
		GracefulDegradation = v38,
		Cover = v39,
		Body = module.createElement(view, {
			tag = "col gap-large size-full-0 auto-y",
			padding = Vector2.new(v11.Size.Size_800, v11.Padding.Large),
			sizeConstraint = {
				MaxSize = Vector2.new(groupHeader.contentMaxWidth + 2 * v11.Size.Size_800, 1e999)
			},
			LayoutOrder = frozen2.Body,
			testId = "GroupHeader.Body",
			onAbsoluteSizeChanged = v18
		}, children2),
		Confirmation = 0
	}

	local v40 = if v24.confirmation then module.createElement(module12, {
		confirmation = v24.confirmation,
		onAnswered = v24.answerConfirmation
	}) else nil
	v37.Confirmation = v40
	return createElement(view, v36, v37)
end

local function SduiGroupHeader(p2)
	if p2.state == nil then
		return nil
	end

	return module.createElement(GroupHeaderView, p2)
end

return SduiGroupHeader
