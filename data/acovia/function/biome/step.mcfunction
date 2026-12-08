scoreboard players operation biome_poi x1 = biome_poi x0
scoreboard players add biome_poi x1 63

scoreboard players operation biome_poi z1 = biome_poi z0
scoreboard players add biome_poi z1 63

execute if score biome_poi z1 matches 512.. run scoreboard players add biome_poi x0 64
execute if score biome_poi z1 matches 512.. run scoreboard players set biome_poi z0 -512

execute if score biome_poi x1 matches 512.. run function acovia:biome/stop
execute if score biome_poi x1 matches 512.. run return 0

execute store result storage acovia:biome args.x0 int 1 run scoreboard players get biome_poi x0
execute store result storage acovia:biome args.x1 int 1 run scoreboard players get biome_poi x1
execute store result storage acovia:biome args.z0 int 1 run scoreboard players get biome_poi z0
execute store result storage acovia:biome args.z1 int 1 run scoreboard players get biome_poi z1
function acovia:biome/apply with storage acovia:biome args

scoreboard players add biome_poi z0 64

schedule function acovia:biome/step 1t
