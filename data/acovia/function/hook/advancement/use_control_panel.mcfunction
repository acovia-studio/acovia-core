advancement revoke @s only acovia:item_hook/use_control_panel

dialog show @s acovia:menu

execute unless entity @s[gamemode=creative] run function acovia:item/mark_restore
execute unless entity @s[gamemode=creative] run schedule function acovia:item/restore_panels 1t
