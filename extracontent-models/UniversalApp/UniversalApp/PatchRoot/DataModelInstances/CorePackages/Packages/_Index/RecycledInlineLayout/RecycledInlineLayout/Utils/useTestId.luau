local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local CollectionService = game:GetService("CollectionService")

local React = require(parent.React)

local function useTestId(id2, items, count)
	React.useLayoutEffect(function()
		local v

		if count == nil then
			v = id2:map(function(id: string?)
				return { id = id }
			end)
		else
			v = React.joinBindings({ id = id2, count = count })
		end

		local idsByCurrent = {}
		local function apply(p)
			for k, item in items do
				local current = item.current
				local id

				if p.count == nil or k <= p.count then
					id = p.id
				end

				if not (current ~= nil and idsByCurrent[current] ~= id) then
					continue
				end

				if idsByCurrent[current] ~= nil then
					CollectionService:RemoveTag(current, "data-testid=" .. idsByCurrent[current])
				end

				idsByCurrent[current] = id

				if id ~= nil then
					CollectionService:AddTag(current, "data-testid=" .. id)
				end
			end
		end
		apply(v:getValue())
		local __subscribeToBinding = React.__subscribeToBinding(v, apply)
		return function()
			__subscribeToBinding()

			for instance, v2 in idsByCurrent do
				CollectionService:RemoveTag(instance, "data-testid=" .. v2)
			end
		end
	end)
end

return useTestId
