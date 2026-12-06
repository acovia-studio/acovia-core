schedule clear acovia:cycle/enforce_whitelist
schedule function acovia:cycle/enforce_whitelist 20

execute as @a[advancements={acovia:welcome_to_acovia=false}] run function acovia:hook/apply_visitor_mode

# Fallback for a panel whose 1-tick re-arm was lost by a disconnect.
execute if entity @a[tag=acovia_rearm] run function acovia:item/rearm_control_panel