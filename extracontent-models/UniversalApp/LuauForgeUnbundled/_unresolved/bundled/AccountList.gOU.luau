local module = require("@luauforge/bundled/gwp")
local module2 = require("@luauforge/bundled/gAm")
local useLocalization = require("@luauforge/bundled/gAk").Hooks.useLocalization
local useFocusOnMount = require("@luauforge/bundled/gOT").useFocusOnMount

require("@luauforge/bundled/gOV")

local accessoryType = module2.Enums.AccessoryType
local inputSize = module2.Enums.InputSize
local list = module2.List
local listItemInputType = module2.Enums.ListItemInputType
local scrollView = module2.ScrollView
local text = module2.Text
local view = module2.View

local function AccountList(props)
	local v5 = useLocalization({ title = "Authentication.Login.Label.SelectAnAccount" })

	local v6 = useFocusOnMount(props.selectionRef)
	local count = #props.accounts
	local ref = module.useRef(nil)
	local v7 = module.useCallback(function(instance)
		if count == 1 then
			v6(instance)
		end

		local v8 = nil

		if instance ~= nil then
			local guiButton = instance:FindFirstChildWhichIsA("GuiButton", true)

			if guiButton ~= nil then
				v8 = guiButton
			end
		end

		ref.current = v8

		if props.bottomControlRef ~= nil then
			props.bottomControlRef(v8)
		end
	end, { count, v6, props.bottomControlRef })
	local nextSelectionDown = props.nextSelectionDown
	module.useLayoutEffect(function()
		local current = ref.current

		if current ~= nil then
			local v8 = if nextSelectionDown ~= nil then nextSelectionDown.current else nil
			current.NextSelectionDown = v8
		end
	end, { nextSelectionDown })

	local children = {}

	for k, account in props.accounts do
		local v8 = if k == 1 then v6 else nil

		if k == count and props.bottomControlRef ~= nil then
			v8 = v7
		end

		children["Account" .. k] = module.createElement(list.Item, {
			LayoutOrder = k,
			ref = v8,
			description = "@" .. account.name,
			input = listItemInputType.None,
			leading = { type = accessoryType.Avatar, userId = account.id },
			onActivated = function()
				props.onSelect(account.id)
			end,
			title = account.displayName,
			testId = "CrossDeviceMagicSignInAccount"
		})
	end

	return module.createElement(
		view,
		{ Position = props.Position, Size = props.Size, tag = "col gap-large" },
		{
			Title = module.createElement(text, {
				LayoutOrder = 1,
				Text = v5.title,
				tag = "size-full-0 auto-y padding-bottom-xsmall text-heading-large text-align-x-left text-truncate-end content-emphasis"
			}),
			Accounts = module.createElement(view, {
				LayoutOrder = 2,
				tag = "fill size-full-0"
			}, {
				ScrollView = module.createElement(scrollView, {
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromOffset(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
						scrollBarVisibility = module2.Enums.ScrollBarVisibility.None
					},
					Size = UDim2.fromScale(1, 1)
				}, {
					List = module.createElement(
						list.Root,
						{ hasDivider = false, size = inputSize.Medium },
						children
					)
				})
			})
		}
	)
end

return AccountList
