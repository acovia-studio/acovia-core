# inventory_changed 钩子：背包里出现未装填副本时，延迟 1 tick 再补回 armed，
# 避免客户端在延迟下对补回的 consumable 再 use 一次。
advancement revoke @s only acovia:item_hook/rearm_control_panel
schedule function acovia:item/rearm_panels 1t
