# scoreboard players operation loop_poi x1 = loop_poi x0
# scoreboard players add loop_poi x1 15
# scoreboard players operation loop_poi z1 = loop_poi z0
# scoreboard players add loop_poi z1 15

# execute if score loop_poi z1 matches 512.. run scoreboard players add loop_poi x0 16
# execute if score loop_poi z1 matches 512.. run scoreboard players set loop_poi z0 -512
# execute if score loop_poi z1 matches 512.. run return run schedule function acovia:iterator/step 4t

# execute if score loop_poi x1 matches 512.. run return run function acovia:iterator/stop

# execute store result storage acovia:iterator args.x0 int 1 run scoreboard players get loop_poi x0
# execute store result storage acovia:iterator args.x1 int 1 run scoreboard players get loop_poi x1
# execute store result storage acovia:iterator args.z0 int 1 run scoreboard players get loop_poi z0
# execute store result storage acovia:iterator args.z1 int 1 run scoreboard players get loop_poi z1
# function acovia:iterator/apply with storage acovia:iterator args

# scoreboard players add loop_poi z0 16
# schedule function acovia:iterator/step 4t
