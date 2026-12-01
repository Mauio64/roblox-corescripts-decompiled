local Foundation = script:FindFirstAncestor("Foundation")

local ChipSize = require(Foundation.Enums.ChipSize)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(p)
	return {
		gap = { [ChipSize.Small] = p.Padding.XSmall, [ChipSize.Medium] = p.Padding.Small },
		variants = {
			[ChipGroupVariant.Row] = { isWrapped = false },
			[ChipGroupVariant.Wrap] = { isWrapped = true }
		}
	}
end

return function(p, p2, p3)
	local v = VariantsContext.useVariants("ChipGroup", variantsFactory, p)
	return { isWrapped = v.variants[p2].isWrapped, gap = v.gap[p3] }
end
