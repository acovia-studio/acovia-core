scoreboard objectives add command_poi trigger
scoreboard players enable @a command_poi

function acovia:cycle/enforce_whitelist
function acovia:cycle/reset_triggers

execute in minecraft:overworld run worldborder center 0.0 0.0
execute in minecraft:overworld run worldborder set 8182

function acovia:job/setup

# Recover any panels left inert by a restart or a reload.
function acovia:item/arm_control_panel
