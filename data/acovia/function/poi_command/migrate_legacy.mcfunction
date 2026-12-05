function acovia:poi_command/reserved_state
execute unless entity @s[advancements={acovia:welcome_to_acovia=true}] run scoreboard players set @s command_poi 2
