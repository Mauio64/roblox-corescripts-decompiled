local function createMockLocalization()
	return {
		Format = function(_, p: string, p2)
			if p2 and p2.productName then
				return `localized:{p}:{p2.productName}`
			end

			return `localized:{p}`
		end,
		GetLocale = function(): string
			return "en-us"
		end,
		changed = {
			connect = function()
				return {
					disconnect = function() end
				}
			end
		}
	}
end

return createMockLocalization
