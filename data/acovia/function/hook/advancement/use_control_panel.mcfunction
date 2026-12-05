advancement revoke @s only acovia:item_hook/use_control_panel
function acovia:hook/query_hand_number
dialog show @s acovia:menu
scoreboard players set @s command_poi 32
