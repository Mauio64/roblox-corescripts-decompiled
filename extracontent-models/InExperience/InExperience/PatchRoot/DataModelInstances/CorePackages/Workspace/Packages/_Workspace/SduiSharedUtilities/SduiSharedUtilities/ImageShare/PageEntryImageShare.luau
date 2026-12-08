local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local parent = SduiSharedUtilities.Parent

local Foundation = require(parent.Foundation)
local Navigation = require(parent.Navigation)
local Promise = require(parent.Promise)
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)

local SduiFeatureEntryPoint = require(SduiSharedUtilities.SduiFeatureEntryPoint)
local captureScreenshotToShareableFileAsync = require(script.Parent.captureScreenshotToShareableFileAsync)
local imageShareHosts = require(script.Parent.imageShareHosts)
local registerHost = imageShareHosts.registerHost

local useNavigation = Navigation.useNavigation
local useNavigationFocus = Navigation.useNavigationFocus
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens

local v = {
	TopLeft = {
		anchor = Vector2.new(1, 1),
		position = Vector2.new(0, 0),
		direction = Vector2.new(-1, -1)
	},
	TopRight = {
		anchor = Vector2.new(0, 1),
		position = Vector2.new(1, 0),
		direction = Vector2.new(1, -1)
	},
	BottomLeft = {
		anchor = Vector2.new(1, 0),
		position = Vector2.new(0, 1),
		direction = Vector2.new(-1, 1)
	},
	BottomRight = {
		anchor = Vector2.new(0, 0),
		position = Vector2.new(1, 1),
		direction = Vector2.new(1, 1)
	},
	AboveLeft = {
		anchor = Vector2.new(0, 1),
		position = Vector2.new(0, 0),
		direction = Vector2.new(0, -1)
	},
	AboveRight = {
		anchor = Vector2.new(1, 1),
		position = Vector2.new(1, 0),
		direction = Vector2.new(0, -1)
	},
	BelowLeft = {
		anchor = Vector2.new(0, 0),
		position = Vector2.new(0, 1),
		direction = Vector2.new(0, 1)
	},
	BelowRight = {
		anchor = Vector2.new(1, 0),
		position = Vector2.new(1, 1),
		direction = Vector2.new(0, 1)
	}
}

local function hasLaidOut(current): boolean -- 2 equivalent calls inferred from this helper
	return current ~= nil and current.AbsoluteSize.Y > 0
end

local function isShown(guiObject, folder): boolean
	while guiObject ~= nil and guiObject ~= folder do
		if guiObject:IsA("GuiObject") and not guiObject.Visible then
			return false
		end

		guiObject = guiObject.Parent
	end

	return true
end

local function getImages(folder)
	local guiObjects = {}

	for _, guiObject in folder:GetDescendants() do
		if guiObject:IsA("ImageLabel") and guiObject.Image ~= "" and isShown(guiObject, folder) then
			table.insert(guiObjects, guiObject)
		elseif guiObject:IsA("ImageButton") and guiObject.Image ~= "" and isShown(guiObject, folder) then
			table.insert(guiObjects, guiObject)
		end
	end

	return guiObjects
end

local function areImagesLoaded(images): boolean -- 1 equivalent call inferred from this helper
	for _, item in images do
		if not item.IsLoaded or item.AbsoluteSize.Y <= 0 then
			return false
		end
	end

	return true
end

local function waitForRender(ref, ref2, fn)
	local v2 = os.clock() + 5
	local imagesByImage = {}
	local v3 = -1

	while os.clock() < v2 and not fn() do
		local current = ref.current

		if current ~= nil and hasLaidOut(ref2.current) then -- inferred equivalent call
			local images = getImages(current)
			local images2 = {}

			for _, image in images do
				if imagesByImage[image] == image.Image then
					continue
				end

				imagesByImage[image] = image.Image
				table.insert(images2, image)
			end

			if #images2 > 0 then
				task.spawn(function()
					pcall(function()
						ContentProvider:PreloadAsync(images2)
					end)
				end)
			end

			local v4 = #images == v3
			v3 = #images

			if v4 and areImagesLoaded(images) then -- inferred equivalent call
				break
			end
		end

		task.wait(0.1)
	end

	if fn() then
		return
	end

	if ref.current == nil then
		error("PageEntryImageShare template did not lay out")
	elseif not hasLaidOut(ref2.current) then -- inferred equivalent call
		error("PageEntryImageShare template did not lay out")
	end

	if fn() then
		return
	end

	RunService.RenderStepped:Wait()

	if fn() then
		return
	end

	RunService.RenderStepped:Wait()

	if fn() then
		return
	end

	RunService.RenderStepped:Wait()
end

local function RouteBlurWatcher(p): nil
	local v2 = useNavigationFocus()
	local ref = React.useRef(p.onBlur)
	ref.current = p.onBlur
	React.useEffect(function()
		if not v2 then
			ref.current()
		end
	end, { v2 })
	return nil
end

local function PageEntryImageShare(p)
	local v2 = useTokens()
	local v3 = useNavigation() ~= nil
	local styleSheet = useStyleSheet()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(true)
	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(nil)
	local ref7 = React.useRef(nil)

	local function clearRequest() -- 3 equivalent calls inferred from this helper
		setState(nil)
	end

	local function endPreview() -- 4 equivalent calls inferred from this helper
		local current = ref2.current
		ref2.current = nil

		if current ~= nil and current.onDismissed ~= nil then
			current.onDismissed()
		end
	end

	React.useEffect(function()
		ref4.current = true
		return function()
			ref4.current = false
			endPreview() -- inferred equivalent call
			local current = ref.current

			if current ~= nil and not current.started then
				ref.current = nil
				current.reject("PageEntryImageShare was unmounted")
			end
		end
	end, {})

	React.useEffect(function()
		return registerHost(p.configKey, function(identifier: string, data)
			return Promise.new(function(resolve, callback)
				if not ref4.current then
					callback("PageEntryImageShare was unmounted")
					return
				end

				if ref.current ~= nil then
					callback("An image share is already in progress")
					return
				end

				ref3.current += 1
				local current = {
					id = ref3.current,
					identifier = identifier,
					resolve = resolve,
					reject = callback,
					started = false,
					scrimOpacity = 0,
					showCloseButton = 0,
					closeButtonCorner = 0,
					onDismissed = 0
				}
				local scrimOpacity

				if data ~= nil then
					scrimOpacity = data.scrimOpacity
				end

				current.scrimOpacity = scrimOpacity
				current.showCloseButton = data ~= nil and data.showCloseButton == true
				local closeButtonCorner

				if data ~= nil then
					closeButtonCorner = data.closeButtonCorner
				end

				current.closeButtonCorner = closeButtonCorner
				local onDismissed

				if data ~= nil then
					onDismissed = data.onDismissed
				end

				current.onDismissed = onDismissed

				ref.current = current
				endPreview() -- inferred equivalent call
				setState2(false)
				setState(current)
			end)
		end)
	end, { p.configKey })

	React.useEffect(function()
		if state == nil then
			return nil
		end

		local current5 = state
		current5.started = true

		local current = ref6.current

		if current ~= nil then
			current.Enabled = true
		end

		local current2 = ref5.current

		if current2 ~= nil then
			current2.DisplayOrder = -100
		end

		local flag = false
		task.spawn(function()
			local success, result = pcall(function()
				waitForRender(ref5, ref7, function()
					return flag
				end)

				if flag then
					error("PageEntryImageShare was cancelled")
				end

				local current3 = ref6.current

				if current3 ~= nil then
					current3.Enabled = false
				end

				local current4 = ref5.current

				if current4 ~= nil then
					current4.DisplayOrder = 100
				end

				return captureScreenshotToShareableFileAsync({
					keepVisible = current4,
					isCancelled = function()
						return flag
					end
				})
			end)

			if ref.current == current5 then
				ref.current = nil
			end

			if not success or flag then
				local current3 = ref5.current

				if current3 ~= nil then
					current3.DisplayOrder = -100
				end

				local current4 = ref6.current

				if current4 ~= nil then
					current4.Enabled = false
				end
			end

			if ref4.current then
				if success and not flag then
					ref2.current = current5
					setState2(true)
				else
					clearRequest() -- inferred equivalent call
				end
			end

			if success and not flag then
				current5.resolve(result)
			else
				current5.reject(flag and "PageEntryImageShare was cancelled" or result)
			end
		end)

		return function()
			flag = true
		end
	end, { state })

	local function dismissPreview()
		if ref.current ~= nil then
			return
		end

		setState2(false)
		clearRequest() -- inferred equivalent call
		endPreview() -- inferred equivalent call
	end

	local function handleRouteBlur()
		setState2(false)
		clearRequest() -- inferred equivalent call
		endPreview() -- inferred equivalent call
	end

	local routeBlurWatcher

	if v3 then
		routeBlurWatcher = React.createElement(RouteBlurWatcher, { onBlur = handleRouteBlur })
	end

	if state == nil then
		return React.createElement(React.Fragment, nil, { RouteBlurWatcher = routeBlurWatcher })
	end

	local v4 = v2.Color.Common.Scrim.Transparency

	if state2 and type(state.scrimOpacity) == "number" then
		v4 = 1 - math.clamp(state.scrimOpacity, 0, 1)
	end

	local showCloseButton = state2 and state.showCloseButton
	local v5 = v[state.closeButtonCorner or "TopLeft"] or v.TopLeft
	local small = v2.Padding.Small

	local elements = {
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v2.Padding.XLarge),
			PaddingRight = UDim.new(0, v2.Padding.XLarge)
		})
	}

	local createElement = React.createElement
	local v6 = {
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1
	}

	local v7 = {
		Card = React.createElement("TextButton", {
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = ""
		}, {
			Content = React.createElement(SduiFeatureEntryPoint, {
				ref = ref7,
				configKey = p.configKey,
				identifier = state.identifier,
				appPage = p.appPage,
				shouldDisplayLoading = false,
				shouldDisplayError = false,
				Size = UDim2.fromOffset(0, 0),
				AutomaticSize = Enum.AutomaticSize.XY
			}),
			InputSink = React.createElement("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = "",
				ZIndex = 2,
				Active = true
			})
		}),
		CloseButtonCorner = 0
	}
	local closeButtonCorner

	if showCloseButton then
		closeButtonCorner = React.createElement(
			"Frame",
			{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2 },
			{
				CloseButton = React.createElement(Foundation.IconButton, {
					icon = Foundation.Enums.IconName.X,
					variant = Foundation.Enums.ButtonVariant.OverMedia,
					size = Foundation.Enums.InputSize.Small,
					isCircular = true,
					AnchorPoint = v5.anchor,
					Position = UDim2.new(v5.position.X, v5.direction.X * small, v5.position.Y, v5.direction.Y * small),
					onActivated = dismissPreview
				})
			}
		)
	end

	v7.CloseButtonCorner = closeButtonCorner
	local element = createElement("Frame", v6, v7)

	elements[`CardFrame{state.id}`] = element

	local createPortal = ReactRoblox.createPortal
	local createElement2 = React.createElement
	local fragment = React.Fragment
	local sduiImageShareSpinner

	if not state2 then
		sduiImageShareSpinner = React.createElement("ScreenGui", {
			ref = ref6,
			Enabled = true,
			DisplayOrder = 100,
			IgnoreGuiInset = true,
			ResetOnSpawn = false
		}, {
			FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet }),
			Scrim = React.createElement("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = v2.Color.Surface.Surface_0.Color3,
				BackgroundTransparency = 0.4,
				BorderSizePixel = 0,
				AutoButtonColor = false,
				Text = ""
			}, {
				Spinner = React.createElement(Foundation.Loading, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5)
				})
			})
		})
	end

	local createElement3 = React.createElement
	local v8 = {
		ref = ref5,
		DisplayOrder = state2 and 100 or -100,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}
	local v9 = {
		FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet }),
		DismissPreview = 0,
		Background = 0
	}
	local dismissPreview2

	if state2 then
		dismissPreview2 = React.createElement("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 0,
			[React.Event.Activated] = dismissPreview
		})
	end

	v9.DismissPreview = dismissPreview2

	local createElement4 = React.createElement
	local v10 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = 0,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ZIndex = 1
	}
	local backgroundColor

	if state2 then
		backgroundColor = v2.Color.Common.Scrim.Color3
	else
		backgroundColor = v2.Color.Surface.Surface_0.Color3
	end

	v10.BackgroundColor3 = backgroundColor

	v10.BackgroundTransparency = not state2 and 0 or v4
	v9.Background = createElement4("Frame", v10, elements)
	local portal = createPortal(
		createElement2(fragment, nil, {
			SduiImageShareSpinner = sduiImageShareSpinner,
			SduiImageShareSurface = createElement3("ScreenGui", v8, v9)
		}),
		CoreGui
	)

	return React.createElement(React.Fragment, nil, {
		RouteBlurWatcher = routeBlurWatcher,
		Portal = portal
	})
end

return React.memo(PageEntryImageShare)
