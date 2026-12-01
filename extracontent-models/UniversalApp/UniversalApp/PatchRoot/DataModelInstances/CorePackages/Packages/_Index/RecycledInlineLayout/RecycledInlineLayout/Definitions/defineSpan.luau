local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)
require(RecycledInlineLayout.Types)
local Elements = require(RecycledInlineLayout.Definitions.Elements)

local function defineSpan(data)
	local frozen = table.freeze({
		type = "SpanDefinition",
		name = data.name,
		props = PropSpec.normalize(data.name, data.props or {}),
		inherit = table.freeze(table.clone(data.inherit or {})),
		state = table.freeze(table.clone(data.state or {})),
		decoration = data.decoration
	})

	local function construct(p, p2)
		return Elements.createSpanElement(frozen, p, p2)
	end

	return construct, frozen
end

return defineSpan
