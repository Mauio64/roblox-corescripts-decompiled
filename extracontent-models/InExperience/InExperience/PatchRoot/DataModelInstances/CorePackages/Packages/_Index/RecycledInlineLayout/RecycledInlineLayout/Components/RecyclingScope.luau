local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)
local ViewRecyclerReact = require(parent.ViewRecyclerReact)

local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)

local function usePoolDiagnostics(__diagnostics) -- 1 equivalent call inferred from this helper
	return React.useMemo(function()
		if __diagnostics == nil then
			return nil
		end

		return function(data)
			if data.kind == "poolChanged" then
				__diagnostics({
					type = "pool",
					action = data.action,
					kind = ViewTypes.getName(data.itemViewType) or "row"
				})
			end
		end
	end, { __diagnostics })
end

return {
	RecyclingScope = function(props)
		return React.createElement(ViewRecyclerReact.RecyclingScope, {
			maxPoolSize = props.maxPoolSize or 32,
			diagnostics = usePoolDiagnostics(props.__diagnostics) -- inferred equivalent call
		}, props.children)
	end
}
