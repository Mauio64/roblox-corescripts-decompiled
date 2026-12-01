local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local AnimatedChipGroupContainer = require(script.Parent.AnimatedChipGroup.AnimatedChipGroupContainer)
require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)

local FIntBuildExperienceFTUXChipExhaustedThresholdPx = require(BuildExperience.Flags.FIntBuildExperienceFTUXChipExhaustedThresholdPx)

local FFlagBuildExperienceFTUXChipLoadInAnimation = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipLoadInAnimation)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)

local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local IconName = Foundation.Enums.IconName
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getIconName(promptChip) -- 1 equivalent call inferred from this helper
	if promptChip.value == "2D" then
		return IconName.SquareCheck
	end

	if promptChip.value == "3D" then
		return IconName.CubeVertexes
	end

	return IconName.PlusLarge
end

local function useChipExhaustionListener(props)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)
	local ref3 = React.useRef(false)
	local ref4 = React.useRef(props.promptChips)

	React.useEffect(function()
		if ref4.current ~= props.promptChips then
			ref2.current = false
			ref3.current = false
		end

		ref4.current = props.promptChips
	end, { props.promptChips })

	React.useEffect(function()
		local onExhausted = props.onExhausted

		if onExhausted == nil then
			return
		end

		local current = ref.current

		if current == nil then
			return
		end

		local scrollingFrame = current:FindFirstChildWhichIsA("ScrollingFrame", true)

		if scrollingFrame == nil then
			return
		end

		local function checkExhaustion()
			if FFlagBuildFTUXChipInfiniteScroll and (props.isLoading or #props.promptChips == 0 or ref3.current) then
				return
			end

			local v = scrollingFrame.AbsoluteCanvasSize.X - scrollingFrame.AbsoluteWindowSize.X
			local promptChips

			if v > 0 then
				local x = scrollingFrame.CanvasPosition.X

				if v - FIntBuildExperienceFTUXChipExhaustedThresholdPx <= x then
					if not ref2.current then
						ref2.current = true
						promptChips = props.promptChips
						onExhausted(function(p)
							if FFlagBuildFTUXChipInfiniteScroll and not p and ref4.current == promptChips then
								ref2.current = false
								ref3.current = true
							end
						end)
					end
				elseif
					FFlagBuildFTUXChipInfiniteScroll
					and scrollingFrame.AbsoluteWindowSize.X > 0
					and v <= 0
					and not ref2.current
				then
					ref2.current = true
					promptChips = props.promptChips
					onExhausted(function(p)
						if FFlagBuildFTUXChipInfiniteScroll and not p and ref4.current == promptChips then
							ref2.current = false
							ref3.current = true
						end
					end)
				end
			elseif
				FFlagBuildFTUXChipInfiniteScroll
				and scrollingFrame.AbsoluteWindowSize.X > 0
				and v <= 0
				and not ref2.current
			then
				ref2.current = true
				promptChips = props.promptChips
				onExhausted(function(p)
					if FFlagBuildFTUXChipInfiniteScroll and not p and ref4.current == promptChips then
						ref2.current = false
						ref3.current = true
					end
				end)
			end
		end
		local canvasPositionChangedConnection = scrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			if not ref3.current then
				checkExhaustion()
				return
			end

			local v = scrollingFrame.AbsoluteCanvasSize.X - scrollingFrame.AbsoluteWindowSize.X

			if v > 0 and scrollingFrame.CanvasPosition.X < v - FIntBuildExperienceFTUXChipExhaustedThresholdPx then
				ref3.current = false
			end
		end)
		local absoluteCanvasSizeChangedConnection

		if FFlagBuildFTUXChipInfiniteScroll then
			absoluteCanvasSizeChangedConnection = scrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(checkExhaustion)
		else
			absoluteCanvasSizeChangedConnection = nil
		end

		local absoluteWindowSizeChangedConnection

		if FFlagBuildFTUXChipInfiniteScroll then
			absoluteWindowSizeChangedConnection = scrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(checkExhaustion)
		else
			absoluteWindowSizeChangedConnection = nil
		end

		if FFlagBuildFTUXChipInfiniteScroll then
			checkExhaustion()
		end

		return function()
			canvasPositionChangedConnection:Disconnect()

			if absoluteCanvasSizeChangedConnection then
				absoluteCanvasSizeChangedConnection:Disconnect()
			end

			if absoluteWindowSizeChangedConnection then
				absoluteWindowSizeChangedConnection:Disconnect()
			end
		end
	end, { props.onExhausted, props.promptChips, props.isLoading })

	return ref
end

local function PromptChipGroup(props)
	local v = useTokens()
	local v2

	if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
		v2 = useChipExhaustionListener(props)
	end

	local chips = {}

	for k, promptChip in props.promptChips do
		local onActivated = props.onActivated
		chips[k] = {
			text = promptChip.value,
			leading = getIconName(promptChip), -- inferred equivalent call
			onActivated = onActivated ~= nil and function()
				onActivated(promptChip)
			end or nil
		}
	end

	local children = {}

	if props.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
		for i = 1, 3 do
			children[`Skeleton{i}`] = React.createElement(Skeleton, {
				LayoutOrder = i,
				radius = Radius.Circle,
				Size = UDim2.fromOffset(v.Size.Size_2800, v.Size.Size_800),
				testId = `PromptChipGroup.Skeleton{i}`
			})
		end
	end

	local createElement = React.createElement
	local v3 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col size-full-0 auto-y padding-bottom-large padding-top-small clip",
		testId = "PromptChipGroup"
	}
	local content

	if props.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
		content = React.createElement(
			View,
			{ tag = "row gap-small size-full-0 auto-y", testId = "PromptChipGroup.Skeletons" },
			children
		)
	elseif
		(FFlagBuildExperienceFTUXChipLoadInAnimation or FFlagBuildFTUXChipInfiniteScroll)
		and (#chips > 0 or props.isLoading)
	then
		content = React.createElement(AnimatedChipGroupContainer, {
			chips = chips,
			chipGroupRef = v2,
			animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
			skeletonCount = props.isLoading and (FFlagBuildFTUXChipInfiniteScroll and #chips > 0 and 1 or 3) or 0
		})
	else
		local createElement2 = React.createElement
		local v4 = {
			chips = chips,
			size = ChipSize.Medium,
			variant = ChipGroupVariant.Row,
			ref = 0,
			testId = "PromptChipGroup.Chips"
		}

		if not (FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll) then
			v2 = nil
		end

		v4.ref = v2
		content = createElement2(ChipGroup, v4)
	end

	return createElement(View, v3, { Content = content })
end

return PromptChipGroup
