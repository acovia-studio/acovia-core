function acovia:poi_command/reserved_state
gamemode adventure @s
scoreboard players enable @s command_poi
recipe give @s acovia:control_panel

execute if entity @s[advancements={acovia:welcome_to_acovia=true}] run gamemode survival @s
execute unless entity @s[advancements={acovia:welcome_to_acovia=true}] run scoreboard players set @s command_poi 2
