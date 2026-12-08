local t = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/t")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")

local fFlagAXSduiSeeAllResponsiveColumns = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags").FFlagAXSduiSeeAllResponsiveColumns

require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")

local interface = t.interface
local v5 = {
	id = t.string,
	type = t.string,
	hydrationPriority = t.number,
	hydrationCount = t.number,
	content = t.table,
	previewColumns = t.optional(t.number),
	previewColumnsByScreenSize = 0,
	title = 0,
	description = 0,
	cardStyle = 0,
	cardFooters = 0,
	tagId = 0
}

local v6 = if fFlagAXSduiSeeAllResponsiveColumns then t.optional(t.map(t.string, t.number)) else nil
v5.previewColumnsByScreenSize = v6

v5.title = t.optional(t.string)
v5.description = t.optional(t.string)
v5.cardStyle = t.optional(t.table)
v5.cardFooters = t.optional(t.table)
v5.tagId = t.optional(t.string)
return { marketplaceCatalogSortResponseItemValidator = interface(v5) }
