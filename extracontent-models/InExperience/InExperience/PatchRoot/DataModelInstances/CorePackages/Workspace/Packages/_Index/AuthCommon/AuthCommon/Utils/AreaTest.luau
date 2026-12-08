return {
	IsPointInRect = function(rect: Rect, p): boolean
		local min = rect.Min
		local max = rect.Max
		return p.X >= min.X and p.Y >= min.Y and p.X <= max.X and p.Y <= max.Y
	end
}
