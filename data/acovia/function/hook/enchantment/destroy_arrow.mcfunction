particle minecraft:lava ~ ~ ~ 3 3 3 10 256 force
summon minecraft:tnt ~ ~ ~ {explosion_power:128,fuse:-1,block_state:{id:"minecraft:air"}}
kill @s
