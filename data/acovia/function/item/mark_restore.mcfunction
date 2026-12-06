execute if entity @s[tag=acovia_restore_mainhand] run tag @s remove acovia_restore_mainhand
execute if entity @s[tag=acovia_restore_offhand] run tag @s remove acovia_restore_offhand
execute if entity @s[tag=acovia_restore_no_slot] run tag @s remove acovia_restore_no_slot

execute if predicate acovia:has_control_panel_mainhand run return run tag @s add acovia_restore_mainhand
execute if predicate acovia:has_control_panel_offhand run return run tag @s add acovia_restore_offhand
execute unless entity @s[tag=acovia_restore_mainhand] unless entity @s[tag=acovia_restore_offhand] run return run tag @s add acovia_restore_no_slot
