scoreboard objectives add command_poi trigger
scoreboard players enable @a command_poi

function acovia:cycle/20t
function acovia:cycle/reset_triggers

execute in minecraft:overworld run worldborder center 0.0 0.0
execute in minecraft:overworld run worldborder set 12288

function acovia:job/setup

# Recover any panels left unarmed by a restart or reload.
function acovia:item/arm_control_panel
