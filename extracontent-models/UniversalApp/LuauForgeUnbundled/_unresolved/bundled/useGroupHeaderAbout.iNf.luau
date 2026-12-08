local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iNg")
local module3 = require("@luauforge/bundled/iNh")
require("@luauforge/bundled/iMr")
local module4 = require("@luauforge/bundled/iMD")
local module5 = require("@luauforge/bundled/iMs")
local appPage = require("@luauforge/bundled/iME").AppPage
local navigateDown = require("@luauforge/bundled/iMF").Thunks.NavigateDown
local module6 = require("@luauforge/bundled/iNi")
local module7 = require("@luauforge/bundled/iNj")

local groupHeader = module4.getGroupHeader()
local useGroupsWrapperContext = module4.Contexts.useGroupsWrapperContext
local fFlagSignalsNavP3Dispatch = module5.FFlagSignalsNavP3Dispatch
local fFlagEnableGroupHeader = module5.FFlagEnableGroupHeader

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/iNk").NavigationCommands else nil

local signal = module2.createSignal(0)

local function useGroupHeaderAbout(data)
	local groupId = data.groupId
	local hasDescription = data.hasDescription
	local dispatch = data.sduiContext.dependencies.dispatch
	local v5 = module.useMemo(function()
		return groupHeader.aboutStore.getAbout(groupId)
	end, { groupId })
	local v6 = module3.useSignalState(v5.data)

	local v7 = useGroupsWrapperContext()
	local v8 = module3.useSignalState(v7.getReturnCount or signal)
	local ref = module.useRef(nil)
	module.useEffect(function()
		if not (hasDescription and tonumber(groupId)) then
			return
		end

		local v9 = not (ref.current == nil) and ref.current ~= v8
		ref.current = v8
		groupHeader.aboutStore.fetchAbout(groupId, v9)
	end, { groupId, hasDescription, v8 })

	local onOpened = data.onOpened
	local description = data.description
	local name = data.name

	local v9 = module.useCallback(function()
		onOpened()

		if not hasDescription then
			return
		end

		local v10

		if v6 and next(v6) ~= nil then
			v10 = v6
		else
			v10 = { description = description, name = name }
		end

		if description == nil or description == "" then
			v10 = table.clone(v10)
			v10.description = nil
		end

		local v11 = if type(v10.name) == "string" then v10.name else name

		local v13 = if fFlagEnableGroupHeader then appPage.GroupHeaderAboutDetailsSheet else appPage.AboutDetailsSheet
		local v12 = {
			name = v13,
			extraProps = {
				sections = module7(v10, module6.ProfileTypes.Community, v11),
				profileName = v11,
				coversScreen = fFlagEnableGroupHeader and true or nil
			}
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v12))
		else
			dispatch(navigateDown(v12))
		end
	end, { onOpened, hasDescription, v6, description, name, dispatch })

	local nameHistory = if v6 then v6.nameHistory else nil
	local v11

	if (description == nil or description == "") and (v6 == nil or v6.socialLinks == nil) then
		v11 = type(nameHistory) == "table" and next(nameHistory) ~= nil
	else
		v11 = true
	end

	return { hasMoreDetails = v11, openAboutDetails = v9 }
end

return useGroupHeaderAbout
