local module = require("@luauforge/deferred/esG")
local dataStatus = require("@luauforge/deferred/esL").DataStatus
local fFlagSchoolsEntryRequiresOpenSchool = require("@luauforge/deferred/fii").FFlagSchoolsEntryRequiresOpenSchool

local module2 = require("@luauforge/deferred/esI")
local searchFilterPredicate = require("@game/CorePackages/Packages/_Index/SocialLibraries/SocialLibraries/Utils/searchFilterPredicate")
local module4 = require("@luauforge/deferred/fij")
local module5 = require("@luauforge/deferred/fik")
local module6 = require("@luauforge/deferred/etp")
local module7 = require("@luauforge/deferred/etF")
local module8 = require("@luauforge/deferred/etf")
local module9 = require("@luauforge/deferred/esP")
local module10 = require("@luauforge/deferred/etE")
local module11 = require("@luauforge/deferred/fil")
local module12 = require("@luauforge/deferred/fiy")
local module13 = require("@luauforge/deferred/fis")
local module14 = require("@luauforge/deferred/etn")
local module15 = require("@luauforge/deferred/fiA")
local module16 = require("@luauforge/deferred/etL")
local eventNames = module11.EventNames

local function SchoolEntryDecisionContainer(p2)
	local navigation = p2.navigation
	local v5 = module7(navigation)
	local v6 = module6()
	local v7 = module9()
	local v8 = v7.status
	local school = v7.school
	local isLocked = v7.isLocked
	local v9 = fFlagSchoolsEntryRequiresOpenSchool

	if v9 then
		v9 = v6 == true and (v8 == dataStatus.Failed or v8 == dataStatus.Ready and school == nil)
	end

	local v10 = if module14 then module8() == nil else false

	if module14 and v10 and (v8 ~= dataStatus.Ready or not isLocked and school == nil) then
		v8 = dataStatus.NotReady
	end

	local v11 = module11.useSchoolsAnalytics()

	module.useEffect(function(): nil
		if module16 or not module13 then
			return nil
		end

		v11(eventNames.SchoolsEntryImpression)
		return nil
	end, { v11 })

	local ref = module.useRef(false)

	module.useEffect(function(): nil
		if v6 == nil then
			return nil
		elseif v6 == false then
			return nil
		end

		if v8 == dataStatus.NotReady or v9 then
			return nil
		end

		if module15 then
			if ref.current then
				return nil
			end

			ref.current = true
		end

		local v12

		if v8 == dataStatus.Ready and isLocked then
			v12 = module10.SchoolLocked
		elseif v8 == dataStatus.Ready and school ~= nil then
			if school.status == module2.SchoolStatus.Active and not searchFilterPredicate(school.subtype) then
				v12 = module10.SchoolMemberList
			else
				v12 = module10.SchoolWaitlist
			end
		else
			v12 = module10.AddSchoolUpsell
		end

		navigation.replace(v12)
		return nil
	end, { v6, v8, school, isLocked, v9, navigation, v5 })
	local v12

	if v6 == false or v9 then
		v12 = module.createElement(module4, { onDismiss = v5 })
	else
		v12 = module.createElement(module5, { testId = "schools-entry-decision" })
	end

	if module16 and module13 then
		return module.createElement(module.Fragment, nil, {
			PageLoad = module.createElement(module12, {
				eventName = eventNames.SchoolsEntryImpression
			}),
			Content = v12
		})
	end

	return v12
end

return SchoolEntryDecisionContainer
