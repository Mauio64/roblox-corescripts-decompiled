local DefaultBodyColorRanges = require(script.Parent.DefaultBodyColorRanges)

local result = table.create(#DefaultBodyColorRanges)

for k, defaultBodyColorRange in DefaultBodyColorRanges do
	result[k] = {
		id = `swatch-{k}`,
		rangeId = defaultBodyColorRange[1]:ToHex()
	}
end

return result
