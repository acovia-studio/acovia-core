function acovia:poi_command/reserved_state

scoreboard players enable @s command_poi
recipe give @s acovia:control_panel

execute if entity @s[advancements={acovia:welcome_to_acovia=false}] run gamemode adventure @s
execute if entity @s[advancements={acovia:welcome_to_acovia=false}] run scoreboard players set @s command_poi 2

execute if entity @s[advancements={acovia:welcome_to_acovia=true}] run gamemode survival @s
