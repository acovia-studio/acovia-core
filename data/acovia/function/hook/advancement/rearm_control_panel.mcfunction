# inventory_changed hook: any control panel in the inventory (armed,
# remainder, or a panel from an older version) is re-armed here.
advancement revoke @s only acovia:item_hook/rearm_control_panel

item modify entity @s container.* acovia:rearm_control_panel
item modify entity @s weapon.* acovia:rearm_control_panel
