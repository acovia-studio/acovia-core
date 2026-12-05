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
| `32..63` | Control panel | `32` restore; `33..63` reserved |
| `64..95` | Jobs | `64..72` current jobs; `73` leave; `74..95` reserved |
| `96..127` | Server transfer | `96` Acovia; `97` login; `98..127` reserved |

### Handler mapping

| Score | Handler |
|---:|---|
| `-1` | `migrate_legacy` (legacy score → `1`/`2`) |
| `0` | `initialize_player` |
| `32` | `restore_control_panel` |
| `64..72` | `select_warrior` … `select_alchemist` |
| `73` | `leave_job` |
| `96` | `switch_to_acovia` |
| `97` | `switch_to_login` |
| `3..31`, `33..63`, `74..95`, `98..127` | `reserved_state` |

Steady states:

- Whitelisted players stay at `1`.
- Initialized non-whitelisted players stay at `2`.
- `0` is the transient new-player state.
- Legacy `-1` scores are migrated to `1`/`2` by `migrate_legacy`.
- Every other value is a one-shot hook and resets to `1` after its command function.

New players have no score at first; the inverted predicate in `trigger_command_poi` matches them, and the dispatcher sets `command_poi` to `0` before initialization.

## New Player Flow

`acovia:poi_command/initialize_player`:

1. Sets adventure mode.
2. Enables `command_poi`.
3. Unlocks the Control Panel recipe.
4. Sets `command_poi` to `1` if `acovia:welcome_to_acovia` is already granted, otherwise `2`.

`acovia:hook/new_player_gift` gives the welcome kit from `acovia:item/starter_kit`: a yellow shulker box (with the Control Panel in the last slot) plus 64 flight-duration-1 fireworks. The kit is defined in the loot table, not inline in a `give` command.

`acovia:cycle/enforce_whitelist` runs every 20 ticks and keeps scores and game modes in sync:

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

The result is a nether star named **Control Panel** with `acovia:control_panel` custom data.

Right-click behavior:

1. The `consume_item` hook calls `acovia:hook/query_hand_number`, which records which hand was used in `acovia_restore`.
2. It opens `acovia:menu` immediately with a direct `dialog show`.
3. It sets `command_poi` to `32`.
4. The single tick advancement dispatches `acovia:poi_command/restore_control_panel`, which schedules `acovia:item/restore_scheduled` for 1t; that restores the Control Panel into the same hand (or into the inventory as a fallback).

Only the restore is delayed. Opening dialogs from the item hook is a direct function call; it does not wait for `command_poi`.

Mainhand and offhand restores use `loot replace ... weapon.mainhand|weapon.offhand` from `acovia:item/control_panel`; the inventory fallback uses `loot give`. The restore is scheduled 1t so it is guaranteed to run after consumption. This avoids macro functions, a selected-slot scoreboard, and duplicated item components.

`acovia_restore` values:

- `1`: mainhand
- `2`: offhand
- `3`: neither hand matched; give the panel into the inventory
- `4`: both hands matched; restore both

Dialog navigation:

- **Jobs**, **Switch Server**, and **Back to Menu** use the dialog `show_dialog` action directly; they never touch `command_poi`.
- Job selection, leave job, and server transfer need actual commands, so those buttons use `trigger command_poi set ...`.

The dialog buttons:

- Main menu: **Jobs** / **Switch Server**
- Jobs: nine job buttons and **Leave Current Job**
- Server: **Acovia** / **Login Server**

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

- `96` → `acovia:poi_command/switch_to_acovia` → `acovia:transfer/acovia`
- `97` → `acovia:poi_command/switch_to_login` → `acovia:transfer/login`

Requirements:

```properties
function-permission-level=3
```

The receiving server also needs:

```properties
accepts-transfers=true
```
