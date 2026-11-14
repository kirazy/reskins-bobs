-- Copyright (c) 2024 Kirazy
-- Part of Artisanal Reskins: Bob's Mods
--
-- See LICENSE in the project directory for license information.

local _framework = { tiers = require("__reskins-framework__.api.tiers") }
local _sprite_utils = {
	defines = require("__reskins-sprite-utils__.defines"),
	icons = require("__reskins-sprite-utils__.icons"),
}

local Applicators = require("__reskins-assets-api__.api.applicators")
local Mine = require("__reskins-assets-api__.assets.base.entities.mine")

if not mods["bobwarfare"] then
	return
end

local entities = {
	["bob-distractor-mine"] = {
		variant = "distractor",
		payload = { name = "distractor", type_name = "combat-robot" },
	},
	["bob-poison-mine"] = {
		variant = "poison",
		payload = { name = "poison-capsule", type_name = "capsule" },
	},
	["bob-slowdown-mine"] = {
		variant = "slowdown",
		payload = { name = "slowdown-capsule", type_name = "capsule" },
	},
}

local TYPE = "land-mine"

for name, options in pairs(entities) do
	local entity = data.raw[TYPE][name]
	if not entity then
		goto continue
	end

	local sprite_set = Mine.get_sprite_set({ variant = options.variant })
	Applicators.apply_sprite_set(entity, sprite_set)

	-- The corpse and the dying explosion are shared with other entities.
	local icon_assignment = _framework.tiers.icon_assignment_with_tier_labels({
		tier = 0,
		name = entity.name,
		type_name = entity.type,
		composition = Mine.get_icon_composition({ variant = options.variant })
			:add_overlay(options.payload, _sprite_utils.defines.icon_transforms.corners.northwest),
		options = {
			infer_explosion = false,
			infer_corpse = false,
		},
	})
	_sprite_utils.icons.apply_icon_assignment(icon_assignment)

	::continue::
end
