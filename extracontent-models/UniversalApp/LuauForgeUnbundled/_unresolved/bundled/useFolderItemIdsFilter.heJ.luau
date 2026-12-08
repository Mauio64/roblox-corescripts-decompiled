local module = require("@luauforge/bundled/heI")
local module2 = require("@luauforge/bundled/heK")

local useFoldersStore = require("@luauforge/bundled/heH").useFoldersStore
local module3 = require("@luauforge/bundled/heL")
local module4 = require("@luauforge/bundled/heM")

local frozen = table.freeze({})

local function useFolderItemIdsFilter()
	local v5 = useFoldersStore()

	local v6 = module2.useSignalState(v5.getSelectedFolderId)
	local v7 = module2.useSignalState(v5.getSelectedFolder)

	return module.useMemo(function()
		local v8 = if v6 ~= nil then (if v7 == nil then frozen else module3(v7)) else nil

		return {
			itemIdsFilter = function(p2)
				return module4(p2, v8)
			end,
			selectedFolderId = v6
		}
	end, { v6, v7 })
end

return useFolderItemIdsFilter
