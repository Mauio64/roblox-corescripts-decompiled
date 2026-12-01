local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent
local Dash = require(parent.Dash)

local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)

local InputSize = require(Foundation.Enums.InputSize)

local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

require(Foundation.Providers.Style.Tokens)

local function fn(p)
	local function buildOffset(p2: number) -- 6 equivalent calls inferred from this helper
		return {
			offset = p2 * p.Config.UI.Scale
		}
	end

	local function buildOffsets(p2: number, p3: number, p4: number, p5: number)
		return {
			[InputSize.XSmall] = buildOffset(p2), -- inferred equivalent call
			[InputSize.Small] = buildOffset(p3), -- inferred equivalent call
			[InputSize.Medium] = buildOffset(p4), -- inferred equivalent call
			[InputSize.Large] = buildOffset(p5) -- inferred equivalent call
		}
	end

	local function buildCountOffsets(p2: number, p3: number) -- 4 equivalent calls inferred from this helper
		return { [InputSize.Medium] = buildOffset(p2), [InputSize.Large] = buildOffset(p3) } -- inferred equivalent call
	end

	local function buildDots(p2, p3) -- 4 equivalent calls inferred from this helper
		return { [IconButtonIndicatorType.Activity] = p2, [IconButtonIndicatorType.Status] = p3 }
	end

	local types = {
		[IconButtonIndicatorType.Activity] = { verticalDirection = -1 },
		[IconButtonIndicatorType.Status] = { verticalDirection = 1 }
	}

	local v = { size = StatusIndicatorSize.Small }
	local v2 = { size = StatusIndicatorSize.XXSmall }
	local sizes = {
		[IconButtonIndicatorType.Activity] = {
			[InputSize.XSmall] = { size = StatusIndicatorSize.XSmall },
			[InputSize.Small] = v,
			[InputSize.Medium] = v,
			[InputSize.Large] = v
		}
	}

	local status = IconButtonIndicatorType.Status
	sizes[status] = {
		[InputSize.XSmall] = v2,
		[InputSize.Small] = v2,
		[InputSize.Medium] = v2,
		[InputSize.Large] = { size = StatusIndicatorSize.XSmall }
	}

	return {
		types = types,
		sizes = sizes,
		utility = {
			offsets = {
				dots = buildDots(buildOffsets(7, 9, 10, 11), buildOffsets(6, 8, 10, 11)), -- inferred equivalent call
				count = buildCountOffsets(12, 16) -- inferred equivalent call
			},
			overMediaOffsets = { count = buildCountOffsets(12, 12) } -- inferred equivalent call
		},
		rounded = {
			offsets = {
				dots = buildDots(buildOffsets(10, 13, 17, 21), buildOffsets(10, 14, 18, 21)), -- inferred equivalent call
				count = buildCountOffsets(16, 20) -- inferred equivalent call
			},
			overMediaOffsets = {
				dots = buildDots(buildOffsets(6, 8, 11, 14), buildOffsets(7, 10, 13, 15)) -- inferred equivalent call
			}
		},
		circular = {
			offsets = {
				dots = buildDots(buildOffsets(9, 12, 15, 17), buildOffsets(8, 11, 14, 16)), -- inferred equivalent call
				count = buildCountOffsets(15, 18) -- inferred equivalent call
			},
			overMediaOffsets = {}
		}
	}
end

return function(p, p2, flag: boolean, flag2: boolean, p3, flag3: boolean, flag4: boolean)
	local v = VariantsContext.useVariants("IconButtonIndicator", fn, p)
	local v2

	if flag then
		v2 = if flag2 then v.circular else v.rounded
	else
		v2 = v.utility
	end

	local function getOffset(p4) -- 2 equivalent calls inferred from this helper
		local v3

		if flag3 then
			v3 = p4.count
		elseif p4.dots then
			v3 = p4.dots[p3]
		end

		if v3 then
			return v3[p2]
		end

		return {}
	end

	local join = Dash.join
	local kind = v.types[p3]
	local v3 = v.sizes[p3][p2]
	local offset = getOffset(v2.offsets) -- inferred equivalent call
	local v4

	if flag4 then
		v4 = getOffset(v2.overMediaOffsets) -- inferred equivalent call
	else
		v4 = {}
	end

	return join(kind, v3, offset, v4)
end
