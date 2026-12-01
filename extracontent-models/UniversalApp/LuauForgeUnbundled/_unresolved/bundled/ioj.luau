local module = require("@luauforge/bundled/inW")
local module2 = require("@luauforge/bundled/iob")
local module3 = require("@luauforge/bundled/iok")
local module4 = require("@luauforge/bundled/iol")
local module5 = require("@luauforge/bundled/inY")
local module6 = require("@luauforge/bundled/iom")
local groupSidebar = module6.getGroupSidebar()
local module7 = require("@luauforge/bundled/ion")
local module8 = require("@luauforge/bundled/iop")
local textKeys = module6.Common.TextKeys
local useLocalization = require("@luauforge/bundled/iog").Hooks.useLocalization
local module9 = require("@luauforge/bundled/ioq")

local frozen = table.freeze({})

local function SduiGroupSidebar(props)
	local v5 = module.useContext(groupSidebar.Context)
	local v6 = module2.Hooks.useTokens()
	local udim = UDim.new(0, v6.Size.Size_300)
	assert(v5, "Community sidebar requires its page provider")
	local v7 = module4.useSignalState(v5.query)
	local v8 = module4.useSignalState(v5.searchVisible)

	local v9 = module4.useSignalBinding(v5.searchText)
	local v10 = useLocalization({ search = textKeys.LabelSearchMyGroups })
	local v11 = module.useCallback(function()
		v5.setSearchVisible(true)
	end, { v5 })
	local v12 = module.useCallback(function()
		v5.setSearchText("")
		v5.setSearchVisible(false)
	end, { v5 })
	local items = props.items or frozen
	local v13 = module.useMemo(function()
		return module3.createComputed(function(p2)
			local result = {}

			for k, item in items do
				local v14, v15 = module7(item, p2)

				if v14 then
					table.insert(result, {
						id = v14,
						key = groupSidebar.foldSearchText(v15 or ""),
						config = item
					})
				end
			end

			return result
		end)
	end, { items })
	local v14 = module4.useSignalState(v13)
	local v15 = module.useMemo(function()
		local result = {}

		for k, v16 in v14 do
			if v7 == "" or string.find(v16.key, v7, 1, true) then
				table.insert(result, v16)
			end
		end

		return result
	end, { v14, v7 })
	local v16 = module4.useSignalState(v5.revealTarget)
	local v17 = false

	for k, v18 in v14 do
		if v18.id == v16 then
			v17 = true
		end
	end

	local ref = module.useRef(nil)
	module8(ref, v5, v16, v17, #v14 > 0, v7)
	local v18 = module.useCallback(function(p2)
		v5.setScrollPosition(p2.CanvasPosition)
	end, { v5 })
	local v19

	if #items == 0 then
		v19 = props.empty
	elseif not (v7 == "" or #v15 ~= 0) then
		v19 = props.noResults
	end

	local children = {}

	for k, v20 in v15 do
		children[v20.id] = module.createElement(module5.getSduiComponentWrapper(v20.config), {
			componentConfig = v20.config,
			sduiContext = props.sduiContext,
			extraLocalProps = { layoutOrder = k }
		})
	end

	local createElement = module.createElement
	local view = module2.View
	local v20 = {
		tag = "col size-full",
		LayoutOrder = props.layoutOrder,
		testId = props.testId or "GroupSidebar"
	}
	local v21 = {
		Header = module.createElement(module2.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			padding = { left = udim, right = udim }
		}, {
			List = module.createElement(module2.List.Root, {
				size = groupSidebar.listSize,
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false }
			}, { Content = props.header })
		}),
		Heading = 0,
		Content = 0
	}
	local v22

	if props.heading then
		local createElement2 = module.createElement
		local view2 = module2.View

		local v24 = {
			Divider = module.createElement(
				module2.View,
				{ tag = "size-full-0 auto-y padding-y-small", LayoutOrder = 1 },
				{
					Line = module.createElement(module2.Divider, {})
				}
			),
			Row = 0
		}

		local createElement3 = module.createElement
		local view3 = module2.View
		local v25 = {
			tag = "row align-y-center size-full-1000",
			padding = {
				left = UDim.new(0, v6.Padding.XSmall + v6.Padding.Small),
				right = UDim.new(0, v6.Padding.Small)
			},
			LayoutOrder = 2
		}
		local v26

		if v8 then
			v26 = {
				Search = module.createElement(module9, {
					text = v9,
					placeholder = v10.search,
					onChanged = v5.setSearchText,
					onExit = v12,
					exitVariant = "Chevron",
					shouldAutoFocus = true,
					testId = "GroupSidebar.SearchField",
					exitTestId = "GroupSidebar.Search"
				})
			}
		else
			v26 = {
				Title = module.createElement(module2.Text, {
					Text = props.heading,
					tag = "fill size-0-full text-caption-large text-align-x-left content-emphasis",
					LayoutOrder = 1,
					testId = "GroupSidebar.HeadingTitle"
				}),
				OpenSearch = module.createElement(module2.IconButton, {
					icon = module2.Enums.IconName.MagnifyingGlass,
					size = module2.Enums.InputSize.XSmall,
					onActivated = v11,
					LayoutOrder = 2,
					testId = "GroupSidebar.OpenSearch"
				})
			}
		end

		v24.Row = createElement3(view3, v25, v26)
		v22 = createElement2(view2, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = 2,
			padding = { left = udim, right = udim },
			testId = "GroupSidebar.Heading"
		}, v24)
	end

	v21.Heading = v22

	local createElement2 = module.createElement
	local scrollView = module2.ScrollView
	local v23 = {
		LayoutOrder = 3,
		tag = "fill size-full-0",
		testId = "GroupSidebar.MyCommunities",
		scrollingFrameRef = ref,
		onCanvasPositionChanged = v18,
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(1, 0, 0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			scrollBarVisibility = module2.Enums.Visibility.Auto
		}
	}

	local createElement3 = module.createElement
	local view2 = module2.View
	local v25 = {
		tag = "col size-full-0 auto-y",
		padding = {
			top = UDim.new(0, v6.Gap.XXSmall),
			bottom = udim,
			left = udim,
			right = udim
		}
	}

	local v26 = {
		Items = module.createElement(module2.List.Root, {
			size = groupSidebar.listSize,
			hasDivider = false,
			isContained = { isContained = false, hasMargin = false },
			LayoutOrder = 2
		}, {
			Rows = module.createElement(
				module2.View,
				{ tag = "col gap-xxsmall size-full-0 auto-y" },
				children
			)
		}),
		Empty = 0
	}

	local v27 = if v19 then module.createElement(
		module2.View,
		{ tag = "size-full-0 auto-y", LayoutOrder = 3 },
		{ Content = v19 }
	) else nil
	v26.Empty = v27
	v21.Content = createElement2(scrollView, v23, {
		Body = createElement3(view2, v25, v26)
	})
	return createElement(view, v20, v21)
end

return module.memo(SduiGroupSidebar)
