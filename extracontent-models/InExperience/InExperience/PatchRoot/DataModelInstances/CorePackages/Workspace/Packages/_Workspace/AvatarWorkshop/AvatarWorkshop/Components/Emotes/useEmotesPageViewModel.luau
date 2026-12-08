local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local SignalsReact = require(parent.SignalsReact)

require(AvatarWorkshop.Constants.InventoryPagesData)
local useInventoryGridViewModel = require(AvatarWorkshop.Components.Inventory.InventoryGrid.useInventoryGridViewModel)
require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local useShowToast = require(AvatarWorkshop.Hooks.useShowToast)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
require(script.Parent.EmotesPageTypes)

local IconName = Foundation.Enums.IconName
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

local function useEmotesPageViewModel(p)
	local v = useSignalState(getAvatarStateStore)
	local v2 = useSignalState(v.getEquippedEmotes)
	local state, setState = React.useState(1)
	local v3 = useShowToast()
	local alreadyAssigned = useLocalization({
		alreadyAssigned = "Feature.Avatar.EmoteAlreadyAssigned"
	}).alreadyAssigned

	local getAssetCardState = React.useCallback(function(p2: number)
		local isSelected = v2[state] == p2
		return {
			isSelected = isSelected,
			onActivated = function()
				if isSelected then
					v.unequipEmote(state)
					return
				end

				for _, v4 in v2 do
					if v4 == p2 then
						v3({
							title = alreadyAssigned,
							testId = "avatar-workshop-emote-already-assigned-toast"
						})
						return
					end
				end

				v.equipEmote(p2, state)
			end
		}
	end, { v, v2, state, v3, alreadyAssigned })

	local grid = useInventoryGridViewModel({
		pageData = p.pageData,
		getAssetCardState = getAssetCardState
	})

	local slots = React.useMemo(function()
		local result = table.create(8)

		for i = 1, 8 do
			table.insert(result, {
				id = i,
				text = tostring(i),
				slotType = "Asset",
				content = { assetId = v2[i], placeholderIcon = IconName.SquareFaceWavingHand }
			})
		end

		return result
	end, { v2 })

	local onSlotActivated = React.useCallback(function(value)
		if typeof(value) == "number" then
			setState(value)
		end
	end, {})

	return {
		slots = slots,
		activeSlotIds = { [state] = true },
		onSlotActivated = onSlotActivated,
		grid = grid
	}
end

return useEmotesPageViewModel
