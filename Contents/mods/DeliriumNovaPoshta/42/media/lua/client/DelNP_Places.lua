if isServer() then return end
require "DelNP_Shared"
require "ISUI/ISComboBox"

function DelNP.placeLabel(p)
	if p.name then return "#" .. p.id .. " - " .. p.name end
	return getText("IGUI_DelNP_Safehouse") .. " " .. p.id
end

function DelNP.fillPlaces(box, list, current, hint)
	box:clear()
	box.ids = {}
	local found = false
	for _, p in ipairs(list or {}) do
		if p.id == current then found = true end
	end
	box:addOption((not found and current) or hint or getText("IGUI_DelNP_Select"))
	box.selected = 1
	for _, p in ipairs(list or {}) do
		if not box.branchesOnly or p.name then
			box:addOption(DelNP.placeLabel(p))
			local i = #box.options
			box.ids[i] = p.id
			if current == p.id then box.selected = i end
		end
	end
end

function DelNP.placeBox(parent, x, y, w, h, branchesOnly)
	local box = ISComboBox:new(x, y, w, h, nil, nil)
	box:initialise()
	box.branchesOnly = branchesOnly
	DelNP.fillPlaces(box)
	parent:addChild(box)
	return box
end

function DelNP.selectedPlace(box)
	return box.ids[box.selected]
end
