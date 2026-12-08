local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)

local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local clientDataModelCollector = require(BuildExperience.Chat.clientDataModelCollector)
local InGameBuildShell = require(script.Parent.InGameBuildShell)
local InstanceSelectionProtocol = require(script.Parent.InstanceSelectionProtocol)

local function noop() end

local function finishWithInstance(instance) -- 4 equivalent calls inferred from this helper
	InstanceSelectionProtocol.finishSelection({
		status = "selected",
		path = clientDataModelCollector.getInstancePath(instance),
		displayName = instance.Name,
		className = instance.ClassName
	})
end

local function cancelSelection()
	InstanceSelectionProtocol.finishSelection({ status = "cancelled" })
end

local function InstanceSelectionShell(props)
	if FFlagBuildExperienceInGameShellComposer then
		local ref = React.useRef(nil)
		React.useEffect(function()
			local v = 0
			local connections = { props.itemSelected:Connect(function(current)
					if props.isTouchInput() and v ~= 0 then
						ref.current = current
					elseif current ~= nil then
						finishWithInstance(current) -- inferred equivalent call
					end
				end) }

			if props.touchStarted ~= nil then
				table.insert(connections, props.touchStarted:Connect(function()
					v += 1
				end))
			end

			if props.touchEnded ~= nil then
				table.insert(connections, props.touchEnded:Connect(function()
					v = math.max(v - 1, 0)
					local current = ref.current

					if v == 0 and current ~= nil then
						ref.current = nil
						finishWithInstance(current) -- inferred equivalent call
					end
				end))
			end

			return function()
				for _, connection in connections do
					connection:Disconnect()
				end
			end
		end, { props.itemSelected, props.isTouchInput, props.touchStarted, props.touchEnded })

		return React.createElement(InGameBuildShell, {
			isSelecting = true,
			onActivated = noop,
			onSelectionCancelled = cancelSelection
		})
	else
		local state, setState = React.useState(nil)

		React.useEffect(function()
			local itemSelectedConnection = props.itemSelected:Connect(function(instance)
				if props.isTouchInput() then
					setState(instance)
				elseif instance ~= nil then
					finishWithInstance(instance) -- inferred equivalent call
				end
			end)
			return function()
				itemSelectedConnection:Disconnect()
			end
		end, { props.itemSelected, props.isTouchInput })

		return React.createElement(InGameBuildShell, {
			isSelecting = true,
			onActivated = noop,
			onSelectionCancelled = cancelSelection,
			onSelectionConfirmed = state ~= nil and function()
				finishWithInstance(state) -- inferred equivalent call
			end or nil
		})
	end
end

return InstanceSelectionShell
