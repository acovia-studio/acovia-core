execute if entity @s[tag=acovia_restore_offhand] run tag @s remove acovia_restore_offhand

execute if predicate acovia:offhand_empty run return run loot replace entity @s weapon.offhand loot acovia:item/control_panel

loot give @s loot acovia:item/control_panel