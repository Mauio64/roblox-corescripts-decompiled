local CorePackages = game:GetService("CorePackages")
local parent = script.Parent.Parent
local Thunk = require(parent.Thunk)
local Network = require(parent.Services.Network)
local SendCounter = require(parent.Thunks.SendCounter)
local Constants = require(parent.Constants)
local AssetInfo = require(parent.Models.AssetInfo)
local SetAssets = require(parent.Actions.SetAssets)
require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local v = { Network }

local function GetPlusExclusiveItemDetails(items)
	return Thunk.new(script.Name, v, function(object, p)
		local v2 = p[Network]

		local v3 = {}

		for _, item in items do
			table.insert(v3, {
				itemType = Enum.AvatarItemType.Asset.Value,
				id = tonumber(item) or 0
			})
		end

		return v2.getBatchItemDetailsV2(v3):andThen(function(p2)
			if p2 and p2.data then
				local v4 = {}

				for _, v5 in p2.data do
					table.insert(v4, AssetInfo.fromGetItemDetailsV2(v5))
				end

				object:dispatch(SetAssets(v4))
			end

			object:dispatch(SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestSucceeded))
		end, function()
			object:dispatch(SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestRejected))
		end)
	end)
end

return GetPlusExclusiveItemDetails
