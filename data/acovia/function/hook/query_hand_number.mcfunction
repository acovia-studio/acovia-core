scoreboard players reset @s acovia_restore
execute if predicate acovia:has_control_panel_mainhand if predicate acovia:has_control_panel_offhand run return run scoreboard players set @s acovia_restore 4
execute if predicate acovia:has_control_panel_mainhand run return run scoreboard players set @s acovia_restore 1
execute if predicate acovia:has_control_panel_offhand run return run scoreboard players set @s acovia_restore 2
scoreboard players set @s acovia_restore 3
