schedule clear acovia:biome/step

scoreboard objectives add x0 dummy
scoreboard objectives add x1 dummy
scoreboard objectives add z0 dummy
scoreboard objectives add z1 dummy

scoreboard players set biome_poi x0 -512
scoreboard players set biome_poi z0 -512

execute in minecraft:overworld run gamerule max_block_modifications 2000000
function acovia:biome/step
