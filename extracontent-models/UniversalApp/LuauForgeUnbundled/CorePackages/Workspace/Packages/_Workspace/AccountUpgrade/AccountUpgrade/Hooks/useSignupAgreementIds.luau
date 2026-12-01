local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/React")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Promise")
local fetchSignupUserAgreements = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/UserAgreements").FetchSignupUserAgreements
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/RobloxAppHooks").useRoactService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/RoactServiceTags").RoactNetworking
local roactAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/RoactServiceTags").RoactAnalytics
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FIntAccountUpgradeAgreementIdsSubmitWaitMs") / 1000

local function toAgreementIds(items)
	if items == nil then
		return nil
	end

	local ids = {}

	for k, item in items do
		local id = item.id

		if type(id) == "string" and id ~= "" then
			table.insert(ids, id)
		end
	end

	if #ids == 0 then
		return nil
	end

	return ids
end

local function resolveNil(): nil
	return nil
end

local function useSignupAgreementIds(p2)
	local v6 = useRoactService(roactNetworking)
	local v7 = useRoactService(roactAnalytics)
	local ref = React.useRef(nil)

	local v8 = React.useCallback(function()
		if not p2 then
			return Promise.resolve(nil)
		end

		local current = ref.current
			or Promise.try(fetchSignupUserAgreements, v6, v7):andThen(toAgreementIds):catch(resolveNil)

		if ref.current == nil then
			ref.current = current
			current:andThen(function(p3)
				if p3 == nil then
					ref.current = nil
				end
			end)
		end

		return Promise.new(function(callback)
			current:andThen(callback)
			Promise.delay(v5):andThen(function()
				callback(nil)
			end)
		end)
	end, { p2, v6, v7 })

	React.useEffect(function()
		if p2 then
			v8()
		end
	end, { p2, v8 })

	return v8
end

return useSignupAgreementIds
