local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent
local t = require(parent.t)
require(parent.Signals)

local SharedFlags = require(parent.SharedFlags)
local FFlagAXSduiSeeAllResponsiveColumns = SharedFlags.FFlagAXSduiSeeAllResponsiveColumns

require(DataHydration.DataHydrationTypes)

local interface = t.interface
local v = {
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
local previewColumnsByScreenSize

if FFlagAXSduiSeeAllResponsiveColumns then
	previewColumnsByScreenSize = t.optional(t.map(t.string, t.number))
end

v.previewColumnsByScreenSize = previewColumnsByScreenSize

v.title = t.optional(t.string)
v.description = t.optional(t.string)
v.cardStyle = t.optional(t.table)
v.cardFooters = t.optional(t.table)
v.tagId = t.optional(t.string)
return { marketplaceCatalogSortResponseItemValidator = interface(v) }
