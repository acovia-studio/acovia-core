schedule clear acovia:cycle/enforce_whitelist
schedule function acovia:cycle/enforce_whitelist 20

execute as @a[advancements={acovia:welcome_to_acovia=false},scores={command_poi=1}] run scoreboard players set @s command_poi 2
execute as @a[advancements={acovia:welcome_to_acovia=true},scores={command_poi=2}] run function acovia:poi_command/reserved_state

execute as @a[scores={command_poi=2}] run function acovia:hook/apply_visitor_mode
execute as @a[scores={command_poi=1},gamemode=adventure] run gamemode survival @s
