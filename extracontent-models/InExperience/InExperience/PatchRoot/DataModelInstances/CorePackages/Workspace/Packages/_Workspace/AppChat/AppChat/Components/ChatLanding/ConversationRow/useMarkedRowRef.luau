local parent = script:FindFirstAncestor("AppChat").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local ViewRecycler = require(parent.ViewRecycler)

local ConversationRowLookup = require(script.Parent.Parent.ConversationRowLookup)

local function useMarkedRowRef(callback, p)
	local v = ViewRecycler.useRecyclingAssignment()
	local v2 = React.useMemo(function()
		local signal, setRow = Signals.createSignal(nil)
		return {
			getRow = signal,
			setRow = setRow,
			getIsMarking = Signals.createComputed(function(p2): boolean
				return callback(p2).presentationSignal(p2).markRows == true
			end)
		}
	end, { callback })
	local v3 = SignalsReact.useSignalState(v2.getIsMarking)

	local v4 = React.useCallback(function(current)
		if p ~= nil then
			p.current = current
		end

		v2.setRow(current)
	end, { p, v2 })

	React.useEffect(function()
		if not v3 then
			return nil
		end

		local v5 = nil
		local effect = Signals.createEffect(function(p2)
			local id = callback(p2).id
			local row = v2.getRow(p2)
			local v6 = v(p2) ~= nil

			if v5 ~= nil and v5 ~= row then
				ConversationRowLookup.mark(v5, nil)
			end

			v5 = row

			if row ~= nil then
				local mark = ConversationRowLookup.mark

				if not v6 then
					id = nil
				end

				mark(row, id)
			end
		end)
		return function()
			effect()

			if v5 ~= nil then
				ConversationRowLookup.mark(v5, nil)
			end
		end
	end, { callback, v2, v, v3 })
	return if v3 then v4 else nil
end

return useMarkedRowRef
