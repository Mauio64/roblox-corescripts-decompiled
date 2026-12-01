local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local Dash = require(parent.Dash)

require(RecycledInlineLayout.Types)

local v = { none = true, measure = true, split = true }
local v2 = { binding = true, state = true, callback = true }

local testId = { layout = "none", delivery = "binding" }

return {
	normalize = function(p: string, p2)
		if p2.testId ~= nil then
			warn(`RecycledInlineLayout: {p} declares testId, which every Leaf and Span has built in; the declaration is ignored`)
		end

		local clone = table.clone(p2)
		clone.testId = testId
		local values = {}

		for k, v3 in clone do
			local layout = v3.layout
			local delivery = v3.delivery
			assert(layout ~= nil, `{p}.{k}: layout is required ("none", "measure" or "split")`)
			assert(delivery ~= nil, `{p}.{k}: delivery is required ("binding", "state" or "callback")`)
			assert(v[layout], `{p}.{k}: unknown layout impact "{layout}"`)
			assert(v2[delivery], `{p}.{k}: unknown delivery "{delivery}"`)
			assert(delivery ~= "callback" or layout == "none", `{p}.{k}: a callback prop cannot affect layout`)
			values[k] = table.freeze({
				layout = layout,
				delivery = delivery,
				equals = v3.equals or Dash.shallowEqual
			})
		end

		return table.freeze(values)
	end
}
