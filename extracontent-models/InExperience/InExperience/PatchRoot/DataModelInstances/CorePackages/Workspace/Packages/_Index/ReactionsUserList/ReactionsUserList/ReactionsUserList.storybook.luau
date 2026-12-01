local ReactionsUserList = script:FindFirstAncestor("ReactionsUserList")
local parent = ReactionsUserList.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Localization = require(parent.Dev.Localization)
local ReactRoblox = require(parent.Dev.ReactRoblox)
local RoactNavigation = require(parent.Dev.RoactNavigation)
local RoactRodux = require(parent.Dev.RoactRodux)
local RobloxAppLocales = require(parent.Dev.RobloxAppLocales)
local Rodux = require(parent.Dev.Rodux)

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = Localization.LocalizationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(p)
	local styleSheet = useStyleSheet()
	return ReactRoblox.createPortal(React.createElement("StyleLink", { StyleSheet = styleSheet }), p.overlay)
end

local function createStore()
	return Rodux.Store.new(function(p)
		return p
	end, {
		ScreenSize = Vector2.new(600, 600),
		TopBar = { topBarHeight = 0 },
		GlobalGuiInset = { left = 0, top = 0, right = 0, bottom = 0 }
	}, { Rodux.thunkMiddleware })
end

local v = {
	state = { routeName = "appPage" },
	isFocused = function(): boolean
		return true
	end,
	addListener = function()
		return {
			remove = function() end
		}
	end,
	getParam = function(_, p)
		return p
	end,
	navigate = function() end
}

local enus = RobloxAppLocales.Localization.new("en-us")

return {
	name = ReactionsUserList.Name,
	roact = React,
	reactRoblox = ReactRoblox,
	mapStory = function(p)
		return function(props)
			local ref = React.useRef(nil)

			if ref.current == nil then
				local foundationOverlay = Instance.new("Frame")
				foundationOverlay.Name = "FoundationOverlay"
				foundationOverlay.Size = UDim2.fromScale(1, 1)
				foundationOverlay.BackgroundTransparency = 1
				foundationOverlay.ZIndex = 1000
				ref.current = foundationOverlay
			end

			local current = ref.current

			if current.Parent ~= props.focus then
				current.Parent = props.focus
			end

			React.useEffect(function()
				return function()
					current:Destroy()
				end
			end, { current })

			return React.createElement(FoundationProvider, {
				colorMode = ColorMode[props.theme] or ColorMode.Dark,
				device = Device[props.platform] or Device.Desktop,
				overlayGui = current
			}, {
				StyleLink = React.createElement(StyleLinkPortal, { overlay = current }),
				Localization = React.createElement(LocalizationProvider, { localization = enus }, {
					Store = React.createElement(RoactRodux.StoreProvider, { store = createStore() }, {
						Navigation = React.createElement(RoactNavigation.Provider, { value = v }, {
							Story = React.createElement(p, props)
						})
					})
				})
			})
		end
	end,
	storyRoots = { ReactionsUserList }
}
