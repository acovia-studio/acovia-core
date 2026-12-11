execute if dimension acovia:niravos run return 0

execute in acovia:niravos run spreadplayers 0.0 0.0 64 5120 false @s
execute at @s run playsound minecraft:item.totem.use master @s ~ ~ ~
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.24 0.24 0.24 0.3 256 force
effect give @s minecraft:blindness 1 0 true
