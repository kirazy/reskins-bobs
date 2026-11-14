-- Copyright (c) 2024 Kirazy
-- Part of Artisanal Reskins: Bob's Mods
--
-- See LICENSE in the project directory for license information.

---@using data
---@using Reskins.Framework

if not mods["bobgreenhouse"] then
	return
end

local _framework = { tiers = require("__reskins-framework__.api.tiers") }
local _sprite_utils = { defines = require("__reskins-sprite-utils__.defines") }

local IconComposition = require("__reskins-sprite-utils__.icon-composition")
local Icons = require("__reskins-assets-api__.assets.bobs.items.icons")

_framework.tiers.assign_icons_with_tier_labels("item", {
	["bob-seedling"] = { composition = Icons.get_seedling_icon_composition() },
	["bob-fertiliser"] = { composition = Icons.get_fertiliser_icon_composition() },
	["bob-wood-pellets"] = { composition = Icons.get_wood_pellets_icon_composition() },
})

local northwest = _sprite_utils.defines.icon_transforms.corners.northwest

---@type table<string, TieredIconDefinition>
local recipes = {
	["bob-basic-greenhouse-cycle"] = {
		composition = IconComposition:from_named_prototype("wood", "item")
			:add_overlay({ name = "bob-seedling", type_name = "item" }, northwest),
	},
	["bob-advanced-greenhouse-cycle"] = {
		composition = IconComposition:from_named_prototype("wood", "item")
			:add_overlay({ name = "bob-fertiliser", type_name = "item" }, northwest),
	},
}

_framework.tiers.assign_icons_with_tier_labels("recipe", recipes)
