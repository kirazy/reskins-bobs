-- Copyright (c) 2026 Kirazy
-- Part of Artisanal Reskins: Bob's Mods
--
-- See LICENSE in the project directory for license information.

---@using data

if not mods["bobtech"] then
	return
end

local _framework = { tiers = require("__reskins-framework__.api.tiers") }
local _sprite_utils = { icons = require("__reskins-sprite-utils__.icons") }

local IconComposition = require("__reskins-sprite-utils__.icon-composition")

local Lab = require("__reskins-assets-api__.assets.base.entities.lab")

-- The burner lab uses the tint of the burner assembling machine.
local entities = {
	["bob-burner-lab"] = {
		tier = 0,
		tint = util.color("202020"),
	},
}

local TYPE = "lab"

for name, options in pairs(entities) do
	local entity = data.raw[TYPE][name]
	if not entity then
		goto continue
	end

	local tier = _framework.tiers.get_tier(options)

	-- Add the mask and highlights from the tintable lab set to Bob's burner sprites.
	local composition = IconComposition:from_prototype(entity)
		:add_canvas(Lab.get_mask_icon_composition({ tint = options.tint }))

	Lab.apply_mask(entity, { tint = options.tint })

	local icon_assignment = _framework.tiers.icon_assignment_with_tier_labels({
		tier = tier,
		name = entity.name,
		type_name = entity.type,
		composition = composition,
	})
	_sprite_utils.icons.apply_icon_assignment(icon_assignment)

	::continue::
end
