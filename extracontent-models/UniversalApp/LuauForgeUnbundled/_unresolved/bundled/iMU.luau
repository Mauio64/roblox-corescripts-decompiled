local module = require("@luauforge/bundled/iMD")
local module2 = require("@luauforge/bundled/iMV")
local module3 = require("@luauforge/bundled/iMW")
local module4 = require("@luauforge/bundled/iMv")
local getSduiPageEntrySnackbarStore = require("@luauforge/bundled/iMX").getSduiPageEntrySnackbarStore
local module5 = require("@luauforge/bundled/iMs")
local module6 = require("@luauforge/bundled/iMY")

local module7 = require("@luauforge/bundled/iMG")
local module8 = require("@luauforge/bundled/iMZ")

local url = module2.Url
local fFlagEnableAbuseReportRevampFlow = module5.FFlagEnableAbuseReportRevampFlow

local module9 = require("@luauforge/bundled/iNa")

local actions = module7.Actions
local iconName = module4.Enums.IconName

local textKeys = module.Common.TextKeys

local function showSnackbar(p2, p3, p4)
	getSduiPageEntrySnackbarStore().show(p2.configKey, { title = p3, icon = p4 })
end

local function reportFailure(groupId, data)
	local endpointName = data.endpointName
	module6.logResponseError(endpointName, { StatusCode = data.statusCode })
	module6.DiscoveryEventErrorLogger.reportError(endpointName, "Error updating community membership", {
		communityId = groupId,
		statusCode = data.statusCode,
		errorCode = data.errorCode,
		statusMessage = data.statusMessage
	})
end

local function settle(data, fn, p2, fn2)
	local flag = false
	local v5

	if data.createChallengeWrapper then
		v5 = data.createChallengeWrapper(function()
			flag = true
		end)
	end

	return fn(v5):andThen(function(p3)
		return data.refresh(p2):andThen(function(): boolean
			return p3.alreadyApplied ~= true
		end)
	end, function(p3)
		if flag then
			return false
		end

		reportFailure(data.groupId, p3)
		local v7 = fn2(p3)
		local triangleExclamation = iconName.TriangleExclamation
		getSduiPageEntrySnackbarStore().show(data.configKey, {
			title = v7,
			icon = triangleExclamation
		})

		local v8 = p3.statusCode == nil or p3.statusCode == 0
		return data.refresh(not v8 and "none" or p2):andThen(function(): boolean
			return false
		end)
	end)
end

local function errorCopy(p2, p3)
	return function()
		return p2.localize(p3)
	end
end

local function afterConfirming(p2, p3, fn)
	return p2.confirm(p3):andThen(function(p4)
		if p4 then
			return (fn())
		end

		return false
	end)
end

local function openCreatorHubProfile(p2)
	p2.openWebView(`{url.CREATOR_HUB_URL}dashboard/group/profile?activeTab=GroupProfileTab&groupId={p2.groupId}`)

	return module3.resolve(true)
end

local v5 = {
	[actions.Join] = function(data)
		return settle(data, function(p2)
			return module8.join(data.groupId, p2)
		end, "joined", function(p2)
			local localize = data.localize
			local v6 = if p2.errorCode == 18 then textKeys.MessageGroupMembershipsUnavailableError else textKeys.MessageJoinGroupError
			return localize(v6)
		end):andThen(function(p2): boolean
			if not p2 then
				return false
			end

			if data.isBusinessProfile then
				local localize = data.localize(textKeys.MessageFollowSuccess, {
					name = data.name
				})
				local circleCheck = iconName.CircleCheck
				getSduiPageEntrySnackbarStore().show(data.configKey, {
					title = localize,
					icon = circleCheck
				})

				return true
			else
				local header = data.readHeader()
				local v6 = (not header or type(header.buttons) ~= "table") and {} or header.buttons
				local role_name = if header then header.role_name else nil
				local v7

				if table.find(v6, actions.CancelJoinRequest) then
					v7 = textKeys.MessageJoinGroupPendingSuccess
				elseif type(role_name) == "string" and role_name ~= "" then
					v7 = textKeys.MessageJoinGroupSuccess
				end

				if not v7 then
					return true
				end

				local localize = data.localize(v7)
				local circleCheck = iconName.CircleCheck
				getSduiPageEntrySnackbarStore().show(data.configKey, {
					title = localize,
					icon = circleCheck
				})

				return true
			end
		end)
	end,
	[actions.CancelJoinRequest] = function(data)
		local function fn(p2)
			return module8.cancelJoinRequest(data.groupId, data.userId, p2)
		end
		local messageDefaultError = textKeys.MessageDefaultError
		return settle(data, fn, "left", function()
			return data.localize(messageDefaultError)
		end)
	end,
	[actions.Leave] = function(data)
		local function leave()
			return settle(data, function(p2)
				return module8.leave(data.groupId, data.userId, p2)
			end, "left", function(p2)
				if data.isBusinessProfile then
					return data.localize(textKeys.MessageUnfollowError)
				end

				return p2.userFacingMessage or data.localize(textKeys.MessageLeaveGroupError)
			end)
		end

		if data.isBusinessProfile then
			return (settle(data, function(p2)
				return module8.leave(data.groupId, data.userId, p2)
			end, "left", function(p2)
				if data.isBusinessProfile then
					return data.localize(textKeys.MessageUnfollowError)
				end

				return p2.userFacingMessage or data.localize(textKeys.MessageLeaveGroupError)
			end))
		end

		return (data.confirm("leave"):andThen(function(p2)
			if p2 then
				return (leave())
			end

			return false
		end))
	end,
	[actions.ClaimOwnership] = function(p2)
		local function fn(p3)
			return module8.claimOwnership(p2.groupId, p3)
		end
		local messageClaimOwnershipError = textKeys.MessageClaimOwnershipError
		return settle(p2, fn, "joined", function()
			return p2.localize(messageClaimOwnershipError)
		end):andThen(function(p3)
			if not p3 then
				return p3
			end

			local localize = p2.localize(textKeys.MessageClaimOwnershipSuccess)
			local circleCheck = iconName.CircleCheck
			getSduiPageEntrySnackbarStore().show(p2.configKey, {
				title = localize,
				icon = circleCheck
			})

			return p3
		end)
	end,
	[actions.MakePrimary] = function(p2)
		return afterConfirming(p2, "makePrimary", function()
			local function fn(p3)
				return module8.makePrimary(p2.groupId, p3)
			end
			local v8 = p2
			local messageMakePrimaryError = textKeys.MessageMakePrimaryError
			return settle(p2, fn, "primaryChanged", function()
				return v8.localize(messageMakePrimaryError)
			end)
		end)
	end,
	[actions.RemovePrimary] = function(p2)
		return afterConfirming(p2, "removePrimary", function()
			local function fn(p3)
				return module8.removePrimary(p3)
			end
			local v8 = p2
			local messageRemovePrimaryError = textKeys.MessageRemovePrimaryError
			return settle(p2, fn, "primaryChanged", function()
				return v8.localize(messageRemovePrimaryError)
			end)
		end)
	end,
	[actions.Configure] = function(p2)
		p2.openWebView(`{url.BASE_URL}communities/configure?id={p2.groupId}`)
		return module3.resolve(true)
	end,
	[actions.TransferGroup] = openCreatorHubProfile,
	[actions.Deactivate] = openCreatorHubProfile,
	[actions.Share] = function(data)
		require("@luauforge/bundled/iNb").ExternalContentSharingProtocol.default:setClipboardText({
			context = "groupHomepage",
			text = `{url.BASE_URL}share/g/{data.groupId}`
		})

		local localize = data.localize("Feature.Catalog.Toast.LinkCopied")
		local circleCheck = iconName.CircleCheck
		getSduiPageEntrySnackbarStore().show(data.configKey, {
			title = localize,
			icon = circleCheck
		})

		return module3.resolve(true)
	end,
	[actions.Report] = function(data)
		if fFlagEnableAbuseReportRevampFlow and module9 then
			local module10 = require("@luauforge/bundled/iNc")
			local module11 = require("@luauforge/bundled/iNd")
			local closeCentralOverlay = require("@luauforge/bundled/iNe").Thunks.CloseCentralOverlay
			data.dispatch(module11({
				abuseVector = module10.Group,
				targetId = data.groupId,
				onClose = function()
					data.dispatch(closeCentralOverlay())
				end
			}))
		else
			data.openWebView(`{url.BASE_URL}abusereport/group?id={data.groupId}`)
		end

		return module3.resolve(true)
	end
}

return table.freeze(v5)
