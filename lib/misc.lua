-- worlds worst filename but whatever we ball

-- CardAreas
CrissCross.custom_card_areas = function(game)
	for _, mechanic in pairs(CrissCross.Mechanics) do
		if mechanic.custom_card_areas then
		    mechanic.custom_card_areas(game)
		end
	end
end
