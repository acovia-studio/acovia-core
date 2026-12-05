function acovia:poi_command/reserved_state
function acovia:job/leave

tellraw @s [{"text":"You left your current job.","color":"yellow"}]
title @s actionbar [{"text":"Job left","color":"yellow"}]
playsound minecraft:entity.arrow.shoot master @s
