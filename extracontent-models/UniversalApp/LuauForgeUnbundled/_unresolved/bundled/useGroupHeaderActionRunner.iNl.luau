local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iML")
local module3 = require("@luauforge/bundled/iMW")
local module4 = require("@luauforge/bundled/iNm")
require("@luauforge/bundled/iMr")
local module5 = require("@luauforge/bundled/iMX")
local module6 = require("@luauforge/bundled/iMD")
require("@luauforge/bundled/iNi")

require("@luauforge/bundled/iMG")
local module7 = require("@luauforge/bundled/iMU")

local groupHeader = module6.getGroupHeader()
local useGroupsWrapperContext = module6.Contexts.useGroupsWrapperContext

local function useGroupHeaderActionRunner(data)
	local groupId = data.groupId
	local sduiContext = data.sduiContext
	local frame = data.frame
	local configKey = sduiContext.configKey or ""

	local v5 = useGroupsWrapperContext()
	local v6 = module2.useNavigation()
	local state, setState = module.useState(false)

	local ref = module.useRef(false)
	local state2, setState2 = module.useState(nil)
	local ref2 = module.useRef(nil)

	local v7 = module.useCallback(function(p2)
		return module3.new(function(current)
			ref2.current = current
			setState2(p2)
		end)
	end, {})

	local v8 = module.useCallback(function(p2)
		local current = ref2.current
		ref2.current = nil
		setState2(nil)

		if current then
			current(p2)
		end
	end, {})

	module.useEffect(function()
		return function()
			local current = ref2.current
			ref2.current = nil

			if current then
				current(false)
			end
		end
	end, {})

	local v9 = module.useCallback(function(p2)
		return function(p3)
			if p3 == "none" then
				return frame.refreshHeader()
			end

			module4.Group.getGroupInfoStore(false).notifyMembershipChanged()
			return frame.waitForMembershipRefresh(p2)
		end
	end, { frame.refreshHeader, frame.waitForMembershipRefresh })

	return {
		isBusy = state,
		runAction = module.useCallback(function(p2, callback)
			local v10 = module7[p2]

			if not v10 or ref.current then
				return
			end

			if callback then
				callback()
			end

			local function createChallengeWrapper(callback2)
				local middleware = require("@luauforge/bundled/iNn").Middleware
				return function(p3)
					return middleware.createChallengeNetwork(function(p4)
						return middleware.InterceptChallenge(p4):catch(function(p5)
							callback2()
							return module3.reject(p5)
						end)
					end, p3)
				end
			end

			local membershipChangeCount = module4.Group.getGroupInfoStore(false).membershipChangeCount(false)
			ref.current = true
			setState(true)
			v10({
				groupId = groupId,
				userId = v5.userId,
				dispatch = sduiContext.dependencies.dispatch,
				openWebView = v5.navigateTo.webView,
				refresh = v9(membershipChangeCount),
				readHeader = function()
					local sduiApiStore = module5.getSduiApiStore()
					local v11 = sduiApiStore.getInputData(configKey, "groupHeader", false)
						or sduiApiStore.getInputData(configKey, nil, false)

					if v11 then
						return v11.header
					end

					return nil
				end,
				createChallengeWrapper = createChallengeWrapper,
				confirm = v7,
				isBusinessProfile = data.isBusinessProfile,
				name = data.name,
				configKey = configKey,
				localize = function(p3, p4)
					return sduiContext.dependencies.localization:Format(p3, p4)
				end
			}):finally(function()
				ref.current = false
				setState(false)
			end)
		end, {
			v9,
			v7,
			groupId,
			configKey,
			v5,
			sduiContext,
			data.isBusinessProfile,
			data.name
		}),
		openVerificationModal = module.useCallback(function()
			v6.navigate(groupHeader.verificationModalRoute, {
				disabledReason = data.joinDisabledReason
			})
		end, { v6, data.joinDisabledReason }),
		confirmation = state2,
		answerConfirmation = v8
	}
end

return useGroupHeaderActionRunner
