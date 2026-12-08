local function getSelfViewCornerPosition(p, data)
	local screenSize = data.screenSize
	local windowSize = data.windowSize
	local screenSideOffset = data.screenSideOffset

	if p == Enum.SelfViewPosition.TopLeft then
		return UDim2.fromOffset(screenSideOffset, data.windowPadding)
	end

	if p == Enum.SelfViewPosition.TopRight then
		return UDim2.fromOffset(screenSize.X - (windowSize.X.Offset + screenSideOffset), data.windowPadding)
	end

	if p == Enum.SelfViewPosition.BottomLeft then
		return UDim2.fromOffset(
			screenSideOffset,
			screenSize.Y - (data.topBarHeight + windowSize.Y.Offset + data.windowPadding)
		)
	end

	if p == Enum.SelfViewPosition.BottomRight then
		return UDim2.fromOffset(
			screenSize.X - (windowSize.X.Offset + screenSideOffset),
			screenSize.Y - (data.topBarHeight + windowSize.Y.Offset + data.windowPadding)
		)
	end

	return nil
end

return getSelfViewCornerPosition
