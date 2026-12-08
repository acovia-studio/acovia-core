# 收尾：释放所有 forceload，恢复 gamerule，清掉排程
execute in minecraft:overworld run forceload remove all
execute in minecraft:overworld run gamerule max_block_modifications 32768
schedule clear acovia:biome/step

scoreboard objectives remove x0
scoreboard objectives remove x1
scoreboard objectives remove z0
scoreboard objectives remove z1

data remove storage acovia:biome args

say DONE!