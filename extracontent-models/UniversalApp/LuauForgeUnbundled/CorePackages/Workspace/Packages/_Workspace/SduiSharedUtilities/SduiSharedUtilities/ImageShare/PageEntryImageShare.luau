local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/Foundation")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/Navigation")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/Promise")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/ReactRoblox")

local SduiFeatureEntryPoint = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/SduiFeatureEntryPoint")
local captureScreenshotToShareableFileAsync = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/ImageShare/captureScreenshotToShareableFileAsync")
local registerHost = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/ImageShare/imageShareHosts").registerHost

local useNavigation = Navigation.useNavigation
local useNavigationFocus = Navigation.useNavigationFocus
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens

local v5 = {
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

local function hasLaidOut(p2): boolean
	return p2 ~= nil and p2.AbsoluteSize.Y > 0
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

	for i, guiObject in folder:GetDescendants() do
		if guiObject:IsA("ImageLabel") and guiObject.Image ~= "" and isShown(guiObject, folder) then
			table.insert(guiObjects, guiObject)
		elseif guiObject:IsA("ImageButton") and guiObject.Image ~= "" and isShown(guiObject, folder) then
			table.insert(guiObjects, guiObject)
		end
	end

	return guiObjects
end

local function areImagesLoaded(items): boolean
	for k, item in items do
		if not item.IsLoaded or item.AbsoluteSize.Y <= 0 then
			return false
		end
	end

	return true
end

local function waitForRender(ref, ref2, fn)
	local v6 = os.clock() + 5
	local imagesByImage = {}
	local v7 = -1

	while os.clock() < v6 and not fn() do
		local current = ref.current

		if current ~= nil then
			local current2 = ref2.current
			local v8 = not (current2 == nil) and current2.AbsoluteSize.Y > 0

			if v8 then
				local images = getImages(current)
				local images2 = {}

				for k, image in images do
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

				local v9 = #images == v7
				v7 = #images

				if v9 then
					local flag = true
					local flag2

					for k, image in images do
						if not image.IsLoaded or image.AbsoluteSize.Y <= 0 then
							flag2 = false
							flag = false
							break
						end
					end

					if flag then
						flag2 = true
					end

					if flag2 then
						break
					end
				end
			end
		end

		task.wait(0.1)
	end

	if fn() then
		return
	end

	if ref.current == nil then
		error("PageEntryImageShare template did not lay out")
	else
		local current = ref2.current
		local v8 = not (current == nil) and current.AbsoluteSize.Y > 0

		if not v8 then
			error("PageEntryImageShare template did not lay out")
		end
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

local function RouteBlurWatcher(p2): nil
	local v6 = useNavigationFocus()
	local ref = React.useRef(p2.onBlur)
	ref.current = p2.onBlur
	React.useEffect(function()
		if not v6 then
			ref.current()
		end
	end, { v6 })
	return nil
end

local function PageEntryImageShare(p2)
	local v6 = useTokens()
	local v7 = useNavigation() ~= nil
	local v8 = useStyleSheet()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local ref = React.useRef(nil)

	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(true)
	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(nil)
	local ref7 = React.useRef(nil)

	local function clearRequest()
		setState(nil)
	end

	local function endPreview()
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
			local current = ref2.current
			ref2.current = nil

			if current ~= nil and current.onDismissed ~= nil then
				current.onDismissed()
			end

			local current2 = ref.current

			if current2 ~= nil and not current2.started then
				ref.current = nil
				current2.reject("PageEntryImageShare was unmounted")
			end
		end
	end, {})

	React.useEffect(function()
		return registerHost(p2.configKey, function(p3, data)
			return Promise.new(function(p4, callback)
				if not ref4.current then
					callback("PageEntryImageShare was unmounted")
					return
				end

				if ref.current ~= nil then
					callback("An image share is already in progress")
					return
				end

				ref3.current += 1
				local v10 = {
					id = ref3.current,
					identifier = p3,
					resolve = p4,
					reject = callback,
					started = false,
					scrimOpacity = 0,
					showCloseButton = 0,
					closeButtonCorner = 0,
					onDismissed = 0
				}

				local v11 = if data ~= nil then data.scrimOpacity else nil
				v10.scrimOpacity = v11
				v10.showCloseButton = data ~= nil and data.showCloseButton == true
				local v13 = if data ~= nil then data.closeButtonCorner else nil
				v10.closeButtonCorner = v13
				local v14 = if data ~= nil then data.onDismissed else nil
				v10.onDismissed = v14

				ref.current = v10
				local current = ref2.current
				ref2.current = nil

				if current ~= nil and current.onDismissed ~= nil then
					current.onDismissed()
				end

				setState2(false)
				setState(v10)
			end)
		end)
	end, { p2.configKey })

	React.useEffect(function()
		if state == nil then
			return nil
		end

		local v9 = state
		v9.started = true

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

			if ref.current == v9 then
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
					ref2.current = v9
					setState2(true)
				else
					setState(nil)
				end
			end

			if success and not flag then
				v9.resolve(result)
			else
				v9.reject(flag and "PageEntryImageShare was cancelled" or result)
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
		setState(nil)

		local current = ref2.current
		ref2.current = nil

		if current ~= nil and current.onDismissed ~= nil then
			current.onDismissed()
		end
	end

	local function handleRouteBlur()
		setState2(false)
		setState(nil)

		local current = ref2.current
		ref2.current = nil

		if current ~= nil and current.onDismissed ~= nil then
			current.onDismissed()
		end
	end

	local v9

	if v7 then
		v9 = React.createElement(RouteBlurWatcher, { onBlur = handleRouteBlur })
	end

	if state == nil then
		return React.createElement(React.Fragment, nil, { RouteBlurWatcher = v9 })
	end

	local v10 = v6.Color.Common.Scrim.Transparency

	if state2 and type(state.scrimOpacity) == "number" then
		v10 = 1 - math.clamp(state.scrimOpacity, 0, 1)
	end

	local showCloseButton = state2 and state.showCloseButton
	local v11 = v5[state.closeButtonCorner or "TopLeft"] or v5.TopLeft
	local small = v6.Padding.Small

	local elements = {
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, v6.Padding.XLarge),
			PaddingRight = UDim.new(0, v6.Padding.XLarge)
		})
	}

	local createElement = React.createElement
	local v13 = {
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1
	}

	local v14 = {
		Card = React.createElement("TextButton", {
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = ""
		}, {
			Content = React.createElement(SduiFeatureEntryPoint, {
				ref = ref7,
				configKey = p2.configKey,
				identifier = state.identifier,
				appPage = p2.appPage,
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

	local v15 = if showCloseButton then React.createElement(
		"Frame",
		{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2 },
		{
			CloseButton = React.createElement(Foundation.IconButton, {
				icon = Foundation.Enums.IconName.X,
				variant = Foundation.Enums.ButtonVariant.OverMedia,
				size = Foundation.Enums.InputSize.Small,
				isCircular = true,
				AnchorPoint = v11.anchor,
				Position = UDim2.new(
					v11.position.X,
					v11.direction.X * small,
					v11.position.Y,
					v11.direction.Y * small
				),
				onActivated = dismissPreview
			})
		}
	) else nil
	v14.CloseButtonCorner = v15
	local element = createElement("Frame", v13, v14)

	elements[`CardFrame{state.id}`] = element

	local createPortal = ReactRoblox.createPortal
	local createElement2 = React.createElement
	local fragment = React.Fragment

	local v18 = if not state2 then React.createElement("ScreenGui", {
		ref = ref6,
		Enabled = true,
		DisplayOrder = 100,
		IgnoreGuiInset = true,
		ResetOnSpawn = false
	}, {
		FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = v8 }),
		Scrim = React.createElement("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = v6.Color.Surface.Surface_0.Color3,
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
	}) else nil

	local createElement3 = React.createElement
	local v20 = {
		ref = ref5,
		DisplayOrder = state2 and 100 or -100,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}
	local v21 = {
		FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = v8 }),
		DismissPreview = 0,
		Background = 0
	}
	local v22

	if state2 then
		v22 = React.createElement("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 0,
			[React.Event.Activated] = dismissPreview
		})
	end

	v21.DismissPreview = v22

	local createElement4 = React.createElement
	local v24 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = 0,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ZIndex = 1
	}

	local v25 = if state2 then v6.Color.Common.Scrim.Color3 else v6.Color.Surface.Surface_0.Color3
	v24.BackgroundColor3 = v25

	v24.BackgroundTransparency = not state2 and 0 or v10
	v21.Background = createElement4("Frame", v24, elements)
	local portal = createPortal(
		createElement2(fragment, nil, {
			SduiImageShareSpinner = v18,
			SduiImageShareSurface = createElement3("ScreenGui", v20, v21)
		}),
		CoreGui
	)

	return React.createElement(React.Fragment, nil, {
		RouteBlurWatcher = v9,
		Portal = portal
	})
end

return React.memo(PageEntryImageShare)
