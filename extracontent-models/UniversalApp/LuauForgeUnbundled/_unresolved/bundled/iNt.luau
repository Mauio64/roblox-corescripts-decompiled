local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iNg")
local module4 = require("@luauforge/bundled/iNh")
local module5 = require("@luauforge/bundled/iMr")
local groupSidebar = require("@luauforge/bundled/iMD").getGroupSidebar()
local module6 = require("@luauforge/bundled/iNu")
local module7 = require("@luauforge/bundled/iNv")
local useLocalization = require("@luauforge/bundled/iMA").Hooks.useLocalization
local module8 = require("@luauforge/bundled/iNw")

local frozen = table.freeze({})

local function SduiGroupSidebar(props)
	local v5 = module.useContext(groupSidebar.Context)
	local v6 = module2.Hooks.useTokens()
	local udim = UDim.new(0, v6.Size.Size_300)
	assert(v5, "Community sidebar requires its page provider")
	local v7 = module4.useSignalState(v5.query)
	local v8 = module4.useSignalState(v5.searchVisible)

	local v9 = module4.useSignalBinding(v5.searchText)
	local v10 = useLocalization({
		search = "CommonUI.Controls.Action.Search",
		cancel = "CommonUI.Controls.Action.Cancel"
	})

	local v11 = groupSidebar.useAnalytics()

	local v12 = module.useCallback(function()
		if v5.searchVisible(false) then
			return
		end

		v11.searchClicked()
		v5.setSearchVisible(true)
	end, { v5, v11 })
	local v13 = module.useCallback(function()
		v5.setSearchText("")
		v5.setSearchVisible(false)
	end, { v5 })
	local items = props.items or frozen
	local v14 = module.useMemo(function()
		return module3.createComputed(function(p2)
			local result = {}

			for k, item in items do
				local v15, v16 = module6(item, p2)

				if v15 then
					table.insert(result, {
						id = v15,
						key = groupSidebar.foldSearchText(v16 or ""),
						config = item
					})
				end
			end

			return result
		end)
	end, { items })
	local v15 = module4.useSignalState(v14)
	local v16 = module.useMemo(function()
		local result = {}

		for k, v17 in v15 do
			if v7 == "" or string.find(v17.key, v7, 1, true) then
				table.insert(result, v17)
			end
		end

		return result
	end, { v15, v7 })
	local v17 = module4.useSignalState(v5.revealTarget)
	local v18 = false

	for k, v19 in v15 do
		if v19.id == v17 then
			v18 = true
		end
	end

	local ref = module.useRef(nil)

	local ref2 = module.useRef(nil)
	module7(ref, v5, v17, v18, #v15 > 0, v7, ref2)
	local v19 = module.useCallback(function(p2)
		v5.setScrollPosition(p2.CanvasPosition)
	end, { v5 })
	local v20

	if #items == 0 then
		v20 = props.empty
	elseif not (v7 == "" or #v16 ~= 0) then
		v20 = props.noResults
	end

	local children = {}

	for k, v21 in v16 do
		children[v21.id] = module.createElement(module5.getSduiComponentWrapper(v21.config), {
			componentConfig = v21.config,
			sduiContext = props.sduiContext,
			extraLocalProps = { layoutOrder = k }
		})
	end

	local element = module.createElement(module2.View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = 1,
		padding = { left = udim, right = udim }
	}, {
		List = module.createElement(
			module2.List.Root,
			{ size = groupSidebar.listSize, hasDivider = false },
			{ Content = props.header }
		)
	})
	local v21

	if props.heading then
		local createElement = module.createElement
		local view = module2.View

		local createElement2 = module.createElement
		local view2 = module2.View

		local v25 = if v8 then {
			top = UDim.new(0, v6.Padding.Small),
			bottom = UDim.new(0, v6.Padding.Small),
			left = UDim.new(0, v6.Padding.XSmall)
		} else {
			left = UDim.new(0, v6.Padding.XSmall + v6.Padding.Small),
			right = UDim.new(0, v6.Padding.Small)
		}
		local v26

		if v8 then
			v26 = {
				Search = module.createElement(module8, {
					text = v9,
					placeholder = v10.search,
					onChanged = v5.setSearchText,
					onExit = v13,
					cancelText = v10.cancel,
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
					onActivated = v12,
					LayoutOrder = 2,
					testId = "GroupSidebar.OpenSearch"
				})
			}
		end

		v21 = createElement(view, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = 2,
			padding = { left = udim, right = udim },
			testId = "GroupSidebar.Heading",
			ref = ref2
		}, {
			Row = createElement2(
				view2,
				{
					tag = "row align-y-center size-full-1400",
					padding = v25,
					LayoutOrder = 1
				},
				v26
			)
		})
	end

	local createElement = module.createElement
	local view = module2.View
	local v22 = {
		tag = "col size-full-0 auto-y",
		LayoutOrder = 3,
		testId = "GroupSidebar.MyCommunities",
		padding = {
			top = UDim.new(0, v6.Gap.XXSmall),
			bottom = udim,
			left = udim,
			right = udim
		}
	}

	local v23 = {
		Items = module.createElement(
			module2.List.Root,
			{ size = groupSidebar.listSize, hasDivider = false, LayoutOrder = 2 },
			{
				Rows = module.createElement(
					module2.View,
					{ tag = "col gap-xxsmall size-full-0 auto-y" },
					children
				)
			}
		),
		Empty = 0
	}

	local v24 = if v20 then module.createElement(
		module2.View,
		{ tag = "size-full-0 auto-y", LayoutOrder = 3 },
		{ Content = v20 }
	) else nil
	v23.Empty = v24
	local element2 = createElement(view, v22, v23)

	local element3 = module.createElement(module2.ScrollView, {
		LayoutOrder = 1,
		tag = "fill size-full-0",
		testId = "GroupSidebar.Scroll",
		scrollingFrameRef = ref,
		onCanvasPositionChanged = v19,
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(1, 0, 0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			scrollBarVisibility = module2.Enums.Visibility.Auto
		}
	}, {
		Body = module.createElement(module2.View, {
			tag = "col size-full-0 auto-y padding-top-medium"
		}, {
			Header = element,
			Heading = v21,
			Rows = element2
		})
	})

	return module.createElement(module2.View, {
		tag = "col size-full",
		LayoutOrder = props.layoutOrder,
		testId = props.testId or "GroupSidebar"
	}, { Content = element3 })
end

return module.memo(SduiGroupSidebar)
