local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/Cryo")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/SignalsReact")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/SharedFlags")
local fFlagConnectionManagementChips = SharedFlags.FFlagConnectionManagementChips
local fFlagFriendsDeepLinkScrollToCandidates = SharedFlags.FFlagFriendsDeepLinkScrollToCandidates
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/DataHydration")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCommon/GraphQLServer")
local v5

if fFlagConnectionManagementChips then
	v5 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()
else
	v5 = nil
end

local function useDecoratedTrustedConnections(options)
	if fFlagConnectionManagementChips then
		local userTrustedConnections = v5.getUserTrustedConnections()
		local v6 = SignalsReact.useSignalState(userTrustedConnections.data)
		local v7

		if fFlagFriendsDeepLinkScrollToCandidates then
			v7 = SignalsReact.useSignalState(userTrustedConnections.status)
		end

		local v8 = React.useMemo(function()
			if not options then
				return {}
			end

			local idSet = {}

			for k, option in options do
				idSet[option.id] = true
			end

			return idSet
		end, { options })

		local v9 = React.useMemo(function()
			if not v6 then
				return {}
			end

			local idSet = {}

			for k, v10 in v6 do
				idSet[v10.id] = true
			end

			return idSet
		end, { v6 })

		local v10 = React.useMemo(function()
			if not v6 then
				return {}
			end

			local filtered = Cryo.List.filter(options or {}, function(p2): boolean
				return v9[p2.id] == true
			end)

			local filtered2 = Cryo.List.filter(v6, function(p2): boolean
				return v8[p2.id] ~= true
			end)

			return Cryo.List.join(filtered, filtered2)
		end, { v9, v6, v8 })

		if fFlagFriendsDeepLinkScrollToCandidates then
			return {
				friends = v10,
				isLoading = v7 == DataHydration.DataStatus.NotReady
			}
		end

		return v10
	elseif fFlagFriendsDeepLinkScrollToCandidates then
		return { friends = {}, isLoading = false }
	else
		return nil
	end
end

return useDecoratedTrustedConnections
