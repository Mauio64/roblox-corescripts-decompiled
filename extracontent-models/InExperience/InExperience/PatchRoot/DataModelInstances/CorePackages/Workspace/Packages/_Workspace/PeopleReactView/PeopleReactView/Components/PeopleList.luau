local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local PeopleService = require(parent.PeopleService)
local SignalsReact = require(parent.SignalsReact)

local View = Foundation.View
local useSignalState = SignalsReact.useSignalState

local LazyPersonRow = require(PeopleReactView.Components.List.LazyPersonRow)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local getFFlagAddPeoplePageCardLayout = PeopleService.getService("Flags").GetFFlagAddPeoplePageCardLayout

local function MemoizedPersonRow(data)
	return React.useMemo(function()
		return (React.createElement(LazyPersonRow, {
			key = tostring(data.person.UserId),
			person = data.person,
			layoutOrder = data.index,
			scrollingFrameStore = data.scrollingFrameStore
		}))
	end, { data.person.UserId, data.index, data.scrollingFrameStore })
end

local function buildPersonRows(list, current, current2, scrollingFrameStore)
	local children = {}
	local result = {}
	local v = 0

	if not next(current2) then
		for k, item in list do
			current2[item.UserId] = (k - 1) * math.floor(100000 / #list)
		end
	end

	for k, item in list do
		if current[item.UserId] then
			children[item.UserId] = current[item.UserId]
			result[item.UserId] = current2[item.UserId]
			v = current2[item.UserId]
		else
			if k == 1 then
				v = 0
			else
				local v2 = k + 1
				local v3 = 100000

				while v2 <= #list do
					local userId = list[v2].UserId

					if current2[userId] then
						v3 = current2[userId]
						break
					end

					v2 += 1
				end

				v = math.floor((v + v3) / 2)
			end

			children[item.UserId] = React.createElement(MemoizedPersonRow, {
				person = item,
				index = v,
				scrollingFrameStore = scrollingFrameStore
			})

			result[item.UserId] = v
		end
	end

	return children, result
end

local function PeopleList(p)
	local v = useSignalState(React.useMemo(function()
		return PeopleService.getService("PeopleListStore")
	end, {}).people)
	local ref = React.useRef(nil)

	local ref2 = React.useRef({})
	local ref3 = React.useRef({})

	local personRows, current2 = buildPersonRows(v, ref2.current, ref3.current, p.scrollingFrameStore)
	ref2.current = personRows
	ref3.current = current2

	local current = ref2.current

	return React.createElement(View, {
		tag = "size-full-0 auto-y col gap-small",
		LayoutOrder = not getFFlagAddPeoplePageCardLayout() and 2 or p.LayoutOrder
	}, {
		PeopleList = React.createElement(View, {
			tag = "size-full-0 col gap-small auto-y",
			ref = ref
		}, { current })
	})
end

return React.memo(PeopleList)
