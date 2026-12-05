# Starter kit: yellow shulker box, Control Panel in the last slot, 64 flight-duration-1 fireworks inside.
# Defined in acovia:item/starter_kit.
function acovia:poi_command/reserved_state
scoreboard players enable @s command_poi
recipe give @s acovia:control_panel
gamemode survival @s
loot give @s loot acovia:item/starter_kit
