local function getUtf16Length(p2)
	local utf16Length = 0

	for k, v5 in utf8.codes(p2) do
		utf16Length += v5 > 65535 and 2 or 1
	end

	return utf16Length
end

return getUtf16Length
