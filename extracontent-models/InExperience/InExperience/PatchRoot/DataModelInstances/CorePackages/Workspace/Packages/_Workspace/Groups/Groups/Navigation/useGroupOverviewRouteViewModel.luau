local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)

local function useGroupOverviewRouteViewModel(p: string?)
	local v = useGroupsWrapperContext()
	local v2 = React.useMemo(function()
		return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", v.userId, p)
	end, { v.userId, p })
	local v3 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			if v2 then
				return (SduiSharedUtilities.getSduiApiStore().getTitle(v2.configKey, p2))
			end

			return nil
		end)
	end, { v2 })
	local title = SignalsReact.useSignalState(v3)
	local groupId

	if v2 then
		groupId = v2.groupId
	end

	return { groupId = groupId, title = title }
end

return useGroupOverviewRouteViewModel
