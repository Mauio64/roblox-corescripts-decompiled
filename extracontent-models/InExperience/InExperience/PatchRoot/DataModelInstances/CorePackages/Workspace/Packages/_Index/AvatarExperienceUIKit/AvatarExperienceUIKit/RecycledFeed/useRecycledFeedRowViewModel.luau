local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local ViewRecycler = require(parent.ViewRecycler)

local RecycledFeedConstants = require(script.Parent.RecycledFeedConstants)
local RecycledFeedRowContext = require(script.Parent.RecycledFeedRowContext)
require(script.Parent.RecycledFeedTypes)

local function useRecycledFeedRowViewModel(p)
	local v = SignalsReact.useSignalState(p.itemSignal)
	local v2 = ViewRecycler.useRecyclingIndex()
	local v3 = SignalsReact.useSignalState(v2)
	local v4 = React.useContext(RecycledFeedRowContext)
	local onRowCommitted = v4.onRowCommitted
	local ref = React.useRef(nil)

	local item = v4.itemsByKey[v.key]
	local rowView = v4.rowViews[v.kind]
	local v5

	if item == nil then
		v5 = false
	else
		v5 = item.kind == v.kind
	end

	local v6 = v5 and rowView == nil
	local v7 = v5 and rowView ~= nil
	local payload

	if v7 then
		payload = item.payload
	else
		payload = nil
	end

	React.useEffect(function()
		if v6 then
			warn(`RecycledFeed: no row view for kind "{v.kind}"`)
		end
	end, { v6, v.kind })

	React.useLayoutEffect(function()
		local current = ref.current

		if current ~= nil then
			current:SetAttribute(RecycledFeedConstants.ROW_KEY_ATTRIBUTE, v.key)
		end
	end, { v.key })

	React.useEffect(function()
		onRowCommitted()
	end, { v.key, onRowCommitted, payload })
	local v8

	if item == nil then
		v8 = v4.clearRemovedRows
	else
		v8 = false
	end

	local ref2 = React.useRef(nil)
	local v9 = React.useMemo(function()
		if v7 then
			return (React.createElement(rowView, { itemKey = v.key, payload = payload }))
		end

		return if not v8 then ref2.current else nil
	end, { v7, v8, v.key, rowView, payload })
	ref2.current = v9

	return {
		name = v.key,
		layoutOrder = v3 or 0,
		frameRef = ref,
		content = v9
	}
end

return useRecycledFeedRowViewModel
