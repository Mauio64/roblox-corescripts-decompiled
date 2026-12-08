local module = require("@luauforge/deferred/eCI")
local useLocalization = require("@luauforge/deferred/eDo").Hooks.useLocalization
local dataStatus = require("@luauforge/deferred/eCN").DataStatus

local module2 = require("@luauforge/deferred/eCO")
local module3 = require("@luauforge/deferred/eCK")
local useExperienceIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheet/InExperienceSideSheet/Hooks/useExperienceIcon")
local module5 = require("@luauforge/deferred/eCQ")
require("@luauforge/deferred/eCL")
local module6 = require("@luauforge/deferred/eCP")
local module7 = require("@luauforge/deferred/eDG")
local module8 = require("@luauforge/deferred/fqy")
local module9 = require("@luauforge/deferred/fqY")
local module10 = require("@luauforge/deferred/fre")
local module11 = require("@luauforge/deferred/fro")
local module12 = require("@luauforge/deferred/eCR")
local module13 = require("@luauforge/deferred/eDH")
local module14 = require("@luauforge/deferred/frE")
local module15 = require("@luauforge/deferred/fuJ")
local module16 = require("@luauforge/deferred/fuO")
local module17 = require("@luauforge/deferred/fqz")
local module18 = require("@luauforge/deferred/fqM")
local module19 = require("@luauforge/deferred/fqG")
local module20 = require("@luauforge/deferred/eDN")
local module21 = require("@luauforge/deferred/frn")
local module22 = require("@luauforge/deferred/eDe")

local eventNames = module17.EventNames

local function getRewardMediaImage(list)
	local v5 = if list then list[1] else nil

	if v5 then
		return (useExperienceIcon(v5.assetId))
	end

	return nil
end

local function SchoolWaitlistContainer(p2)
	local navigation = p2.navigation

	local v5 = module17.useSchoolsAnalytics()

	local v6 = useLocalization({
		headerTitle = module6.WaitlistHeaderTitle,
		linkCopied = module6.LinkCopied,
		somethingWentWrong = module6.SomethingWentWrong
	})

	local v7 = module12()
	local status = v7.status
	local school = v7.school
	local isLocked = v7.isLocked

	local v8 = navigation.getParam("justVerifiedSchoolName")

	if module22 and school ~= nil and school.name ~= nil and school.name ~= "" then
		v8 = school.name
	end

	local v9 = school == nil and 0 or school.membersNeededForNextTier
	local v10

	if school == nil or not module5(school.subtype) then
		v10 = module3.SchoolWaitlistVariant.School
	else
		v10 = module3.SchoolWaitlistVariant.Alumni
	end

	local ref = module.useRef(false)
	module.useEffect(function(): nil
		if module20 or not module19 then
			return nil
		end

		if not ref.current and status ~= dataStatus.NotReady and school ~= nil then
			ref.current = true
			v5(eventNames.WaitlistPageLoad, { variant = v10 })
		end

		return nil
	end, { status, school, v10, v5 })

	local ref2 = module.useRef(false)
	module.useEffect(function()
		return function()
			ref2.current = true
		end
	end, {})

	local v11 = module13(navigation)
	local v12 = module.useCallback(function()
		if navigation.isFocused() then
			v11()
		end
	end, { navigation, v11 })

	local v13 = module14()
	local v14 = module.useCallback(function()
		if module19 then
			v5(eventNames.WaitlistShareClick, { variant = v10 })
		end

		v13()
	end, { v10, v5, v13 })

	local v15 = module.useCallback(function()
		if school == nil then
			return
		end

		return module11(school.groupId)
	end, { school })

	local v16 = module.useCallback(function()
		return module.createElement(module10, { onLeaveSchool = v15 })
	end, { v15 })

	module.useEffect(function(): nil
		if isLocked then
			navigation.replace(module7.SchoolLocked)
		end

		return nil
	end, { isLocked, navigation })
	local v17

	if status == dataStatus.NotReady then
		v17 = module.createElement(module8)
	elseif not (school == nil or isLocked) then
		local createElement = module.createElement
		local v19 = {
			title = v6.headerTitle,
			onBack = v12,
			renderTrailing = v16,
			fillContent = true,
			maxContentWidth = module2.Waitlist.MAX_CONTENT_WIDTH,
			testId = "schools-waitlist-page"
		}

		local createElement2 = module.createElement

		local v22 = {
			variant = v10,
			schoolName = v8,
			remainingCount = v9,
			shareMedia = 0,
			onShare = 0,
			inviteList = 0
		}
		local v23

		if v10 == module3.SchoolWaitlistVariant.School then
			local rewards = school.rewards
			local v24 = if rewards then rewards[1] else nil

			if v24 then
				v23 = useExperienceIcon(v24.assetId)
			end
		end

		v22.shareMedia = v23

		v22.onShare = v14

		local v24 = if module21 then module.createElement(module16, { LayoutOrder = 4 }) else nil
		v22.inviteList = v24
		v17 = createElement(module9, v19, { Content = createElement2(module15, v22) })
	end

	if not (module20 and module19) then
		return v17
	end

	return module.createElement(module.Fragment, nil, {
		PageLoad = module.createElement(module18, {
			eventName = eventNames.WaitlistPageLoad,
			fields = { variant = v10 },
			isReady = school ~= nil and status ~= dataStatus.NotReady
		}),
		Content = v17
	})
end

return SchoolWaitlistContainer
