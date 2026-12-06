execute if entity @s[tag=acovia_restore_mainhand] run tag @s remove acovia_restore_mainhand

execute if predicate acovia:mainhand_empty run return run loot replace entity @s weapon.mainhand loot acovia:item/control_panel

loot give @s loot acovia:item/control_panel