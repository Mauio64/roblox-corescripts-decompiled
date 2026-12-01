local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")
local ViewRecyclerReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ViewRecyclerReact")

local ConversationRowLookup = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationRowLookup")

local function useMarkedRowRef(callback, p2)
	local v5 = ViewRecyclerReact.useRecyclingAssignment()
	local v6 = React.useMemo(function()
		local signal, v7 = Signals.createSignal(nil)
		return {
			getRow = signal,
			setRow = v7,
			getIsMarking = Signals.createComputed(function(p3): boolean
				return callback(p3).presentationSignal(p3).markRows == true
			end)
		}
	end, { callback })
	local v7 = SignalsReact.useSignalState(v6.getIsMarking)

	local v8 = React.useCallback(function(current)
		if p2 ~= nil then
			p2.current = current
		end

		v6.setRow(current)
	end, { p2, v6 })

	React.useEffect(function()
		if not v7 then
			return nil
		end

		local v9 = nil
		local effect = Signals.createEffect(function(p3)
			local id = callback(p3).id
			local row = v6.getRow(p3)
			local v10 = v5(p3) ~= nil

			if v9 ~= nil and v9 ~= row then
				ConversationRowLookup.mark(v9, nil)
			end

			v9 = row

			if row ~= nil then
				local mark = ConversationRowLookup.mark

				if not v10 then
					id = nil
				end

				mark(row, id)
			end
		end)
		return function()
			effect()

			if v9 ~= nil then
				ConversationRowLookup.mark(v9, nil)
			end
		end
	end, { callback, v6, v5, v7 })

	if v7 then
		return v8
	end

	return nil
end

return useMarkedRowRef
