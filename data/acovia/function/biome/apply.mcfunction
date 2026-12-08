execute in minecraft:overworld run forceload remove all
$execute in minecraft:overworld run forceload add $(x0) $(z0) $(x1) $(z1)
$execute in minecraft:overworld run fillbiome $(x0) -64 $(z0) $(x1) 319 $(z1) $(biome)
# $execute in minecraft:overworld run fill $(x0) -64 $(z0) $(x1) 319 $(z1) air replace snow
# $execute in minecraft:overworld run fill $(x0) -64 $(z0) $(x1) 319 $(z1) water replace ice
