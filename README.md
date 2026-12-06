# Acovia Core

Acovia's server core datapack: whitelist states, jobs, team prefixes, the Control Panel, and server transfer.

## Command POI

All player commands are routed through the `command_poi` trigger objective. There is exactly one tick advancement:

```text
acovia:tick_listener/trigger_command_poi
```

It fires for any `command_poi` value that is not the steady state `1` (whitelisted) or `2` (non-whitelisted), then dispatches through:

```text
acovia:hook/advancement/trigger_command_poi
```

The dispatcher revokes the advancement, materializes a score for new players, re-enables the trigger, and immediately returns after the matching command function.

### Score layout

Each feature owns a block of 32 values, leaving room for future expansion.

| Range | Area | Values |
|---:|---|---|
| `0..31` | Player state | `0` new; `1` whitelisted; `2` non-whitelisted; `3..31` reserved |
| `32..63` | Control panel | reserved |
| `64..95` | Jobs | `64..72` current jobs; `73` leave; `74..95` reserved |
| `96..127` | Server transfer | `96` Kasomi; `97` login; `98..127` reserved |

### Handler mapping

| Score | Handler |
|---:|---|
| `0` | `initialize_player` |
| `64..72` | `select_warrior` … `select_alchemist` |
| `73` | `leave_job` |
| `96` | `switch_to_kasomi` |
| `97` | `switch_to_login` |
| `3..31`, `32..63`, `74..95`, `98..127` | `reserved_state` |

Steady states:

- Whitelisted players stay at `1`.
- Initialized non-whitelisted players stay at `2`.
- `0` is the transient new-player state.
- Every other value is a one-shot hook and resets to `1` for whitelisted players or `2` for non-whitelisted players after its command function.

New players have no score at first; the inverted predicate in `trigger_command_poi` matches them, and the dispatcher's `scoreboard players enable @s command_poi` creates a `0` score before initialization.

## New Player Flow

`acovia:poi_command/initialize_player`:

1. Sets `command_poi` to `1` if `acovia:welcome_to_acovia` is granted, otherwise `2` (via `reserved_state`).
2. Enables `command_poi`.
3. Unlocks the Control Panel recipe.
4. Non-whitelisted players are set to adventure mode; whitelisted players are set to survival.

`acovia:hook/new_player_gift` gives the welcome kit from `acovia:item/starter_kit`: a single yellow shulker box containing 24 diamonds, 64 emeralds, 64 iron ingots, one stack of spruce logs, 64 flight-duration-1 fireworks, food, tools, armor, utilities, and the Control Panel in the last slot. Everything is inside the shulker; nothing is dropped directly into the player inventory. The kit is defined in the loot table, not inline in a `give` command.

`acovia:cycle/20t` runs every 20 ticks. It keeps scores and game modes in sync, and retries any pending Control Panel restore:

- Non-whitelisted (`2`) players remain visitors.
- Whitelisted (`1`) players are returned to survival if needed.
- The `welcome_to_acovia` advancement is the soft whitelist source of truth.

## Control Panel

Recipe:

```text
  I
I D I
  I
```

- `I` = iron ingot
- `D` = diamond

The result is an enchanted book with no stored enchantments, named **Control Panel**, with `acovia:control_panel` custom data. It uses `minecraft:item_model: "minecraft:nether_star"`, so it still looks like a nether star.

Right-click behavior:

1. The single `consume_item` advancement calls `acovia:hook/advancement/use_control_panel`. It matches the `acovia:control_panel` custom data only; the base item is not checked.
2. The hook opens `acovia:menu`.
3. For players in survival or adventure, the hook calls `acovia:item/mark_restore`. It first clears any restore tags left over from an earlier missed schedule, then checks which hand actually holds the panel at that moment (mainhand first, then offhand) and tags that hand. The hook then schedules `acovia:item/restore_panels` for the next tick.
4. The server consumes the used stack after the trigger. On the next tick `acovia:item/restore_panels` dispatches to `acovia:item/restore_mainhand`, `acovia:item/restore_offhand` or `acovia:item/restore_no_slot`; each removes its own tag. If the tagged hand is still empty it puts the panel back with `loot replace`; if the hand is occupied it gives the panel to the inventory instead. The `no_slot` branch always gives to the inventory.

The restore is deferred by one tick because the engine overwrites the used slot when it finishes the use; in the normal case the panel therefore returns to the same hand slot. The hand is decided from the item predicates at use time. The scheduled function only visits players carrying one of the restore tags, so it does no work for anyone else. A 20-tick pass in `acovia:cycle/20t` retries any leftover restore tag, so a missed one-tick schedule is recovered; if the target hand is occupied by then, the panel goes to the inventory instead of overwriting it. Creative players are skipped because creative items are not consumed; restoring would duplicate the panel. The panel is always a normal, fully armed item: there is no transient "unarmed" copy and no re-arm-by-item-modifier step. Dropping, storing or moving the panel does not change its data. The recipe, the `acovia:item/control_panel` loot table (used by `give_control_panel`) and the starter kit all use the same item definition. `command_poi == 0` remains the single source of truth for "not initialized"; `/trigger command_poi set 0` re-runs the idempotent initialization.

Dialog navigation:

- **Jobs**, **Switch Server**, and **Back to Menu** use the dialog `show_dialog` action directly; they never touch `command_poi`.
- Job selection, leave job, and server transfer need actual commands, so those buttons use `trigger command_poi set ...`.

The dialog buttons:

- Main menu: **Jobs** / **Switch Server**
- Jobs: nine job buttons and **Leave Current Job**
- Server: **Kasomi** / **Login Server**

## Jobs

Jobs are plain scoreboard teams. There is no job tag or job scoreboard; team membership is the job state.

| Job | Command POI | Team | Prefix |
|---|---:|---|---|
| Warrior | `64` | `job_warrior` | `[Warrior]` |
| Miner | `65` | `job_miner` | `[Miner]` |
| Farmer | `66` | `job_farmer` | `[Farmer]` |
| Fisher | `67` | `job_fisher` | `[Fisher]` |
| Builder | `68` | `job_builder` | `[Builder]` |
| Redstone Engineer | `69` | `job_redstone` | `[Redstone]` |
| Explorer | `70` | `job_explorer` | `[Explorer]` |
| Trader | `71` | `job_trader` | `[Trader]` |
| Alchemist | `72` | `job_alchemist` | `[Alchemist]` |

`73` is **Leave Current Job**; `74..95` are reserved for future jobs.

`team join` automatically leaves the previous job team. The team color is reset; only the prefix component is colored.

## Server Transfer

Server transfers use:

- `96` → `acovia:poi_command/switch_to_kasomi` → `acovia:transfer/kasomi` (30500)
- `97` → `acovia:poi_command/switch_to_login` → `acovia:transfer/login`

Requirements:

```properties
function-permission-level=3
```

The receiving server also needs:

```properties
accepts-transfers=true
```
