schedule clear acovia:cycle/reset_triggers
schedule function acovia:cycle/reset_triggers 1200

advancement revoke @a[advancements={acovia:item_hook/use_eroven=true}] only acovia:item_hook/use_eroven
advancement revoke @a[advancements={acovia:item_hook/use_invitation=true}] only acovia:item_hook/use_invitation
advancement revoke @a[advancements={acovia:item_hook/use_rewind_scroll=true}] only acovia:item_hook/use_rewind_scroll

advancement revoke @a[advancements={acovia:tick_listener/beyond_border=true}] only acovia:tick_listener/beyond_border