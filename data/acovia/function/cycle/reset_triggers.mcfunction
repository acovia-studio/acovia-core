schedule clear acovia:cycle/reset_triggers
schedule function acovia:cycle/reset_triggers 1200

advancement revoke @a[advancements={acovia:item_hook/use_eroven=true}] only acovia:item_hook/use_eroven
advancement revoke @a[advancements={acovia:item_hook/use_invitation=true}] only acovia:item_hook/use_invitation
advancement revoke @a[advancements={acovia:item_hook/use_rewind_scroll=true}] only acovia:item_hook/use_rewind_scroll
advancement revoke @a[advancements={acovia:item_hook/use_control_panel_mainhand=true}] only acovia:item_hook/use_control_panel_mainhand
advancement revoke @a[advancements={acovia:item_hook/use_control_panel_offhand=true}] only acovia:item_hook/use_control_panel_offhand
advancement revoke @a[advancements={acovia:item_hook/use_control_panel_fallback=true}] only acovia:item_hook/use_control_panel_fallback

advancement revoke @a[advancements={acovia:tick_listener/beyond_border=true}] only acovia:tick_listener/beyond_border
advancement revoke @a[advancements={acovia:tick_listener/trigger_command_poi=true}] only acovia:tick_listener/trigger_command_poi
