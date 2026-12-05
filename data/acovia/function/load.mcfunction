scoreboard objectives add command_poi trigger
scoreboard objectives add acovia_restore dummy
scoreboard players enable @a command_poi

function acovia:cycle/enforce_whitelist
function acovia:cycle/reset_triggers

execute in minecraft:overworld run worldborder center 0.0 0.0
execute in minecraft:overworld run worldborder set 8182

function acovia:job/setup
