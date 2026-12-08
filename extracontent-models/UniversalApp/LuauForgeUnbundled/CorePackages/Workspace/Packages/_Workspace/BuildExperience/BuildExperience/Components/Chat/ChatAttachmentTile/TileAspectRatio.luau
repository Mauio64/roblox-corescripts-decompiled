return {
	Landscape = 4 / 3,
	Portrait = 0.75,
	Square = 1,
	fit = function(p2): number
		if p2 > 0 and p2 < 1e999 then
			if p2 > 1.05 then
				return 4 / 3
			end

			if p2 < 0.95 then
				return 0.75
			end
		else
			error(`TileAspectRatio.fit needs a positive, finite aspect ratio, got {p2}`)
		end

		return 1
	end
}
