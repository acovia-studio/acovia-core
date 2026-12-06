advancement revoke @s only acovia:tick_listener/beyond_border

title @s actionbar {text:"You have exceeded the data-protected region!", color:"#ff8f00"}
execute as @s at @s run function acovia:hook/border_damage
