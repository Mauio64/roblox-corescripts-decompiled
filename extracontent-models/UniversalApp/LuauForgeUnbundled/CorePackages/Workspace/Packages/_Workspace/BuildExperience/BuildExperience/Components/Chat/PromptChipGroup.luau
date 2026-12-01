local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local AnimatedChipGroupContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AnimatedChipGroup/AnimatedChipGroupContainer")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipExhaustedTelemetry")

local FIntBuildExperienceFTUXChipExhaustedThresholdPx = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildExperienceFTUXChipExhaustedThresholdPx")

local FFlagBuildExperienceFTUXChipLoadInAnimation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipLoadInAnimation")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")

local chipGroup = Foundation.ChipGroup
local chipGroupVariant = Foundation.Enums.ChipGroupVariant
local chipSize = Foundation.Enums.ChipSize
local iconName = Foundation.Enums.IconName
local radius = Foundation.Enums.Radius
local skeleton = Foundation.Skeleton
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getIconName(p2)
	if p2.value == "2D" then
		return iconName.SquareCheck
	end

	if p2.value == "3D" then
		return iconName.CubeVertexes
	end

	return iconName.PlusLarge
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

			local v5 = scrollingFrame.AbsoluteCanvasSize.X - scrollingFrame.AbsoluteWindowSize.X
			local promptChips

			if v5 > 0 then
				local x = scrollingFrame.CanvasPosition.X

				if v5 - FIntBuildExperienceFTUXChipExhaustedThresholdPx <= x then
					if not ref2.current then
						ref2.current = true
						promptChips = props.promptChips
						onExhausted(function(p2)
							if FFlagBuildFTUXChipInfiniteScroll and not p2 and ref4.current == promptChips then
								ref2.current = false
								ref3.current = true
							end
						end)
					end
				elseif
					FFlagBuildFTUXChipInfiniteScroll
					and scrollingFrame.AbsoluteWindowSize.X > 0
					and v5 <= 0
					and not ref2.current
				then
					ref2.current = true
					promptChips = props.promptChips
					onExhausted(function(p2)
						if FFlagBuildFTUXChipInfiniteScroll and not p2 and ref4.current == promptChips then
							ref2.current = false
							ref3.current = true
						end
					end)
				end
			elseif FFlagBuildFTUXChipInfiniteScroll and scrollingFrame.AbsoluteWindowSize.X > 0 and v5 <= 0 and not ref2.current then
				ref2.current = true
				promptChips = props.promptChips
				onExhausted(function(p2)
					if FFlagBuildFTUXChipInfiniteScroll and not p2 and ref4.current == promptChips then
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

			local v5 = scrollingFrame.AbsoluteCanvasSize.X - scrollingFrame.AbsoluteWindowSize.X

			if v5 > 0 and scrollingFrame.CanvasPosition.X < v5 - FIntBuildExperienceFTUXChipExhaustedThresholdPx then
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
	local v5 = useTokens()

	local v6 = if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then useChipExhaustionListener(props) else nil

	local v7 = {}

	for k, promptChip in props.promptChips do
		local onActivated = props.onActivated
		local v8 = { text = promptChip.value, leading = 0, onActivated = 0 }
		local v9

		if promptChip.value == "2D" then
			v9 = iconName.SquareCheck
		else
			v9 = if promptChip.value == "3D" then iconName.CubeVertexes else iconName.PlusLarge
		end

		v8.leading = v9
		v8.onActivated = onActivated ~= nil and function()
			onActivated(promptChip)
		end or nil
		v7[k] = v8
	end

	local children = {}

	if props.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
		for i = 1, 3 do
			children[`Skeleton{i}`] = React.createElement(skeleton, {
				LayoutOrder = i,
				radius = radius.Circle,
				Size = UDim2.fromOffset(v5.Size.Size_2800, v5.Size.Size_800),
				testId = `PromptChipGroup.Skeleton{i}`
			})
		end
	end

	local createElement = React.createElement
	local v9 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col size-full-0 auto-y padding-bottom-large padding-top-small clip",
		testId = "PromptChipGroup"
	}
	local v11

	if props.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
		v11 = React.createElement(
			view,
			{
				tag = "row gap-small size-full-0 auto-y",
				testId = "PromptChipGroup.Skeletons"
			},
			children
		)
	elseif (FFlagBuildExperienceFTUXChipLoadInAnimation or FFlagBuildFTUXChipInfiniteScroll) and (#v7 > 0 or props.isLoading) then
		v11 = React.createElement(AnimatedChipGroupContainer, {
			chips = v7,
			chipGroupRef = v6,
			animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
			skeletonCount = props.isLoading and (FFlagBuildFTUXChipInfiniteScroll and #v7 > 0 and 1 or 3) or 0
		})
	else
		local createElement2 = React.createElement
		local v13 = {
			chips = v7,
			size = chipSize.Medium,
			variant = chipGroupVariant.Row,
			ref = 0,
			testId = "PromptChipGroup.Chips"
		}

		if not (FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll) then
			v6 = nil
		end

		v13.ref = v6
		v11 = createElement2(chipGroup, v13)
	end

	return createElement(view, v9, { Content = v11 })
end

return PromptChipGroup
