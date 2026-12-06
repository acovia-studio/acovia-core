schedule clear acovia:cycle/20t
schedule function acovia:cycle/20t 20

execute as @a[advancements={acovia:welcome_to_acovia=false}] run function acovia:hook/apply_visitor_mode

function acovia:item/restore_panels