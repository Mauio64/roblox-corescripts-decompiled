local function getUtf16Length(p: string)
	local utf16Length = 0

	for _, v in utf8.codes(p) do
		utf16Length += v > 65535 and 2 or 1
	end

	return utf16Length
end

return getUtf16Length
