schedule clear acovia:cycle/enforce_whitelist
schedule function acovia:cycle/enforce_whitelist 20

execute as @a[advancements={acovia:welcome_to_acovia=false}] run function acovia:hook/apply_visitor_mode