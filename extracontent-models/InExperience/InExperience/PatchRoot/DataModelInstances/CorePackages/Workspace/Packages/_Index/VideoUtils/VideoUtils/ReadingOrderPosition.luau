local ReadingOrderPosition = {}

function ReadingOrderPosition.getOffset(p: number, p2: number, p3: number)
	return p / p3 * p2
end

function ReadingOrderPosition.get(p: number, p2: number, p3: number, p4: number)
	return p + ReadingOrderPosition.getOffset(p2, p3, p4)
end

return ReadingOrderPosition
