local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local parent = AccountUpgrade.Parent

local React = require(parent.React)
local Promise = require(parent.Promise)
local UserAgreements = require(parent.UserAgreements)
local FetchSignupUserAgreements = UserAgreements.FetchSignupUserAgreements
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactServiceTags2 = require(parent.RoactServiceTags)
local RoactAnalytics = RoactServiceTags2.RoactAnalytics
local FIntAccountUpgradeAgreementIdsSubmitWaitMs = require(AccountUpgrade.Flags.FIntAccountUpgradeAgreementIdsSubmitWaitMs)

local v = FIntAccountUpgradeAgreementIdsSubmitWaitMs / 1000

local function toAgreementIds(items)
	if items == nil then
		return nil
	end

	local ids = {}

	for _, item in items do
		local id = item.id

		if type(id) == "string" and id ~= "" then
			table.insert(ids, id)
		end
	end

	return if #ids ~= 0 then ids else nil
end

local function resolveNil(): nil
	return nil
end

local function useSignupAgreementIds(flag: boolean)
	local v2 = useRoactService(RoactNetworking)
	local v3 = useRoactService(RoactAnalytics)
	local ref = React.useRef(nil)

	local v4 = React.useCallback(function()
		if not flag then
			return Promise.resolve(nil)
		end

		local current = ref.current
			or Promise.try(FetchSignupUserAgreements, v2, v3):andThen(toAgreementIds):catch(resolveNil)

		if ref.current == nil then
			ref.current = current
			current:andThen(function(p)
				if p == nil then
					ref.current = nil
				end
			end)
		end

		return Promise.new(function(callback)
			current:andThen(callback)
			Promise.delay(v):andThen(function()
				callback(nil)
			end)
		end)
	end, { flag, v2, v3 })

	React.useEffect(function()
		if flag then
			v4()
		end
	end, { flag, v4 })

	return v4
end

return useSignupAgreementIds
