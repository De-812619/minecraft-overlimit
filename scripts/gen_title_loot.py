#!/usr/bin/env python3
"""称号報酬のルート表と、段付与の進捗・関数を書く。

強化エンチャントは scripts/gen_loot.py の BONUS_ENCHANTS（＋近接のソウル／暴食、つるはしの精錬とハイパーディグ）。
指定個数にちょうどなる組を等確率で出す。排他が同じ組に入ったときは、付与時に等確率で一方だけ残す。
"""

from __future__ import annotations

import json
from itertools import combinations
from pathlib import Path

from gen_loot import BONUS_ENCHANTS, resolve_item_exclusive

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "overlimit"
LOOT = DATA / "loot_table" / "title"
FUNC = DATA / "function" / "title"
ADV = DATA / "advancement" / "title"

MELEE_EXTRA = (
    ("overlimit:soul_taker", 1),
    ("overlimit:gluttony", 1),
)
EXCLUSIVE = {
    "sword": (("overlimit:soul_taker", "overlimit:gluttony"),),
    "axe": (("overlimit:soul_taker", "overlimit:gluttony"),),
    "spear": (("overlimit:soul_taker", "overlimit:gluttony"),),
    "pickaxe": (
        ("overlimit:hyper_dig", "overlimit:smelting"),
        ("overlimit:hyper_dig", "minecraft:efficiency"),
    ),
}

KINDS = ("helmet", "boots", "leggings", "chestplate", "sword", "axe", "pickaxe")
MATERIALS = ("diamond", "netherite")


def pool_for(kind: str) -> list[tuple[str, int | dict]]:
    rows = [(ench, level) for ench, level, _chance in BONUS_ENCHANTS[kind]]
    if kind in ("sword", "axe", "spear"):
        rows.extend(MELEE_EXTRA)
    # ボーナス枠は耐久・効率・幸運だけ。精錬とハイパーディグは互いに、効率とも排他。
    if kind == "pickaxe":
        rows.append(("overlimit:smelting", 1))
        rows.append(("overlimit:hyper_dig", 1))
    return rows


def enchant_sets(kind: str, count: int) -> tuple[int, list[tuple[str, ...]]]:
    ids = [ench for ench, _level in pool_for(kind)]
    target = min(count, len(ids))
    if target <= 0:
        raise SystemExit(f"no enchants for {kind}")
    return target, list(combinations(ids, target))


def enchant_map(kind: str, combo: tuple[str, ...]) -> dict:
    levels = {ench: level for ench, level in pool_for(kind)}
    out: dict = {"minecraft:vanishing_curse": 1}
    for ench in combo:
        out[ench] = levels[ench]
    return out


def gear_table(material: str, kind: str, count: int) -> tuple[dict, int]:
    actual, sets = enchant_sets(kind, count)
    pairs = EXCLUSIVE.get(kind, ())
    item = f"minecraft:{material}_{kind}"
    entries = []
    for combo in sets:
        chosen = set(combo)
        modifier: list[dict] = [
            {
                "type": "minecraft:set_enchantments",
                "enchantments": enchant_map(kind, combo),
                "add": False,
            }
        ]
        for ench_a, ench_b in pairs:
            if ench_a in chosen and ench_b in chosen:
                modifier.append(resolve_item_exclusive(ench_a, ench_b))
        entries.append(
            {
                "type": "minecraft:item",
                "name": item,
                "weight": 1,
                "modifier": modifier,
            }
        )
    table = {"type": "minecraft:chest", "pools": [{"rolls": 1, "entries": entries}]}
    return table, actual


def write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def write_text(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def stack_table(source: str, count: int) -> dict:
    return {
        "type": "minecraft:chest",
        "pools": [
            {
                "rolls": 1,
                "entries": [
                    {
                        "type": "minecraft:loot_table",
                        "value": source,
                        "modifier": [
                            {"type": "minecraft:set_count", "count": count, "add": False}
                        ],
                    }
                ],
            }
        ],
    }


def golden_bow() -> dict:
    base = json.loads((DATA / "loot_table" / "golden_bow.json").read_text(encoding="utf-8"))
    entry = base["pools"][0]["entries"][0]
    modifier = entry["modifier"]
    if isinstance(modifier, dict):
        modifier = [modifier]
    modifier.append(
        {
            "type": "minecraft:set_enchantments",
            "enchantments": {
                "minecraft:power": 5,
                "minecraft:infinity": 1,
                "minecraft:unbreaking": 3,
                "minecraft:vanishing_curse": 1,
            },
            "add": False,
        }
    )
    entry["modifier"] = modifier
    return base


def roll_table(hit: int, miss: str) -> dict:
    return {
        "type": "minecraft:chest",
        "pools": [
            {
                "rolls": 1,
                "entries": [
                    {
                        "type": "minecraft:loot_table",
                        "value": "overlimit:title/unlimited_any",
                        "weight": hit,
                    },
                    {
                        "type": "minecraft:loot_table",
                        "value": miss,
                        "weight": 100 - hit,
                    },
                ],
            }
        ],
    }


def unlimited_any() -> dict:
    return {
        "type": "minecraft:chest",
        "pools": [
            {
                "rolls": 1,
                "entries": [
                    {
                        "type": "minecraft:loot_table",
                        "value": "overlimit:unlimited_any",
                        "weight": 5,
                    },
                    {
                        "type": "minecraft:loot_table",
                        "value": "overlimit:unlimited_armor_any",
                        "weight": 8,
                    },
                ],
            }
        ],
    }


def random_gear(material: str, count: int) -> dict:
    return {
        "type": "minecraft:chest",
        "pools": [
            {
                "rolls": 1,
                "entries": [
                    {
                        "type": "minecraft:loot_table",
                        "value": f"overlimit:title/gear/{material}_{kind}_{count}",
                        "weight": 1,
                    }
                    for kind in KINDS
                ],
            }
        ],
    }


RANKS = {
    "warning": {
        "kill": "overlimit.tk.warn",
        "paid": "overlimit.tp.warn",
        "width": "#500",
        "color": "gold",
        "rank": "overlimit.title.rank.warning",
        "icon": "minecraft:golden_helmet",
        "step": 500,
        "rows": [
            ("overlimit:title/gear/diamond_helmet_4", "overlimit.title.item.diamond_helmet"),
            ("overlimit:title/gear/diamond_boots_4", "overlimit.title.item.diamond_boots"),
            ("overlimit:title/gear/diamond_leggings_4", "overlimit.title.item.diamond_leggings"),
            ("overlimit:title/gear/diamond_chestplate_4", "overlimit.title.item.diamond_chestplate"),
            ("overlimit:title/gear/diamond_sword_5", "overlimit.title.item.diamond_sword"),
            ("overlimit:title/gear/diamond_axe_5", "overlimit.title.item.diamond_axe"),
            ("overlimit:title/stack/phoenix_8", "overlimit.title.item.phoenix"),
            ("overlimit:title/stack/quiet_8", "overlimit.title.item.quiet"),
            ("overlimit:title/gear/diamond_pickaxe_4", "overlimit.title.item.diamond_pickaxe"),
            ("overlimit:title/golden_bow", "overlimit.title.item.bow"),
        ],
    },
    "danger": {
        "kill": "overlimit.tk.dang",
        "paid": "overlimit.tp.dang",
        "width": "#200",
        "color": "red",
        "rank": "overlimit.title.rank.danger",
        "icon": "minecraft:diamond_sword",
        "step": 200,
        "rows": [
            ("overlimit:title/gear/diamond_helmet_4", "overlimit.title.item.diamond_helmet"),
            ("overlimit:title/gear/diamond_boots_4", "overlimit.title.item.diamond_boots"),
            ("overlimit:title/gear/diamond_leggings_4", "overlimit.title.item.diamond_leggings"),
            ("overlimit:title/gear/diamond_chestplate_4", "overlimit.title.item.diamond_chestplate"),
            ("overlimit:title/gear/diamond_sword_5", "overlimit.title.item.diamond_sword"),
            ("overlimit:title/gear/diamond_axe_5", "overlimit.title.item.diamond_axe"),
            ("overlimit:title/stack/phoenix_8", "overlimit.title.item.phoenix"),
            ("overlimit:title/stack/quiet_8", "overlimit.title.item.quiet"),
            ("overlimit:title/gear/diamond_pickaxe_5", "overlimit.title.item.diamond_pickaxe"),
            ("overlimit:title/roll/danger_10", "overlimit.title.item.ul_or_sword"),
        ],
    },
    "crisis": {
        "kill": "overlimit.tk.cris",
        "paid": "overlimit.tp.cris",
        "width": "#100",
        "color": "dark_purple",
        "rank": "overlimit.title.rank.crisis",
        "icon": "minecraft:netherite_chestplate",
        "step": 100,
        "rows": [
            ("overlimit:title/gear/netherite_helmet_4", "overlimit.title.item.netherite_helmet"),
            ("overlimit:title/gear/netherite_boots_4", "overlimit.title.item.netherite_boots"),
            ("overlimit:title/gear/netherite_leggings_4", "overlimit.title.item.netherite_leggings"),
            ("overlimit:title/gear/netherite_chestplate_4", "overlimit.title.item.netherite_chestplate"),
            ("overlimit:title/gear/netherite_sword_5", "overlimit.title.item.netherite_sword"),
            ("overlimit:title/gear/netherite_axe_5", "overlimit.title.item.netherite_axe"),
            ("overlimit:title/gear/netherite_pickaxe_5", "overlimit.title.item.netherite_pickaxe"),
            ("overlimit:title/roll/crisis_8", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/crisis_8", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/crisis_8", "overlimit.title.item.ul_or_gear"),
        ],
    },
    "disaster": {
        "kill": "overlimit.tk.disa",
        "paid": "overlimit.tp.disa",
        "width": "#50",
        "color": "blue",
        "rank": "overlimit.title.rank.disaster",
        "icon": "minecraft:netherite_block",
        "step": 50,
        "rows": [
            ("overlimit:title/roll/disaster_5", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_5", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_5", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_5", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_5", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_10", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_10", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_10", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/roll/disaster_10", "overlimit.title.item.ul_or_gear"),
            ("overlimit:title/unlimited_any", "overlimit.title.item.ul"),
        ],
    },
}


def advancement(rank: str, spec: dict) -> dict:
    criteria = {}
    for tier in range(1, 21):
        criteria[str(spec["step"] * tier)] = {"trigger": "minecraft:impossible"}
    return {
        "display": {
            "icon": {"id": spec["icon"]},
            "title": {"translate": spec["rank"]},
            "description": {"translate": f"overlimit.title.desc.{rank}"},
            "frame": "challenge" if rank == "disaster" else "goal" if rank in ("danger", "crisis") else "task",
            "show_toast": True,
            "announce_to_chat": False,
            "hidden": False,
        },
        "parent": "overlimit:title/root",
        "criteria": criteria,
        "requirements": [[name] for name in criteria],
    }


def hook(rank: str) -> dict:
    return {
        "criteria": {
            "kill": {
                "trigger": "minecraft:player_killed_entity",
                "conditions": {
                    "entity": {
                        "type": "minecraft:entity_properties",
                        "entity": "this",
                        "predicate": {
                            "minecraft:entity_tags": {"all_of": [f"overlimit.{rank}"]}
                        },
                    }
                },
            }
        },
        "rewards": {"function": f"overlimit:title/on_{rank}"},
    }


def grant_function(spec: dict) -> str:
    lines = [
        "# scripts/gen_title_loot.py",
        "execute if score #tier overlimit.const matches 21.. run return fail",
    ]
    for tier in range(1, 21):
        mark = spec["step"] * tier
        lines.append(
            f"execute if score #tier overlimit.const matches {tier} run advancement grant @s only overlimit:title/{rank_of(spec)} {mark}"
        )
    lines.append("")
    return "\n".join(lines)


def rank_of(spec: dict) -> str:
    return spec["rank"].rsplit(".", 1)[-1]


def reward_function(loot: str, rank_key: str, color: str, msg: str) -> str:
    return "\n".join(
        [
            "# scripts/gen_title_loot.py",
            f'data modify storage overlimit:title id set value "{loot}"',
            f'data modify storage overlimit:title rank set value "{rank_key}"',
            f'data modify storage overlimit:title color set value "{color}"',
            f'data modify storage overlimit:title msg set value "{msg}"',
            "function overlimit:title/deposit",
            "",
        ]
    )


def pay_function(rank: str, spec: dict) -> str:
    lines = [
        "# scripts/gen_title_loot.py",
        f"scoreboard players add @s {spec['paid']} 1",
        f"scoreboard players operation #tier overlimit.const = @s {spec['paid']}",
        "scoreboard players operation #row overlimit.const = #tier overlimit.const",
        "scoreboard players remove #row overlimit.const 1",
        "scoreboard players operation #row overlimit.const %= #10 overlimit.const",
        "scoreboard players add #row overlimit.const 1",
        "scoreboard players operation #disp overlimit.const = #tier overlimit.const",
        "execute if score #disp overlimit.const > #20 overlimit.const run scoreboard players operation #disp overlimit.const = #20 overlimit.const",
        f"execute if score #tier overlimit.const matches 1..20 run function overlimit:title/grant_{rank}",
    ]
    for index in range(1, 11):
        lines.append(
            f"execute if score #row overlimit.const matches {index} run function overlimit:title/reward/{rank}_{index}"
        )
    lines.extend(
        [
            f"scoreboard players operation #title_goal overlimit.const = @s {spec['kill']}",
            f"scoreboard players operation #title_goal overlimit.const /= {spec['width']} overlimit.const",
            f"execute if score #title_goal overlimit.const > @s {spec['paid']} run function overlimit:title/pay_{rank}",
            "",
        ]
    )
    return "\n".join(lines)


def on_function(rank: str, spec: dict) -> str:
    return "\n".join(
        [
            "# scripts/gen_title_loot.py",
            f"advancement revoke @s only overlimit:title/hook_{rank}",
            "advancement grant @s only overlimit:title/root kill",
            f"scoreboard players add @s {spec['kill']} 1",
            f"scoreboard players add @s {spec['paid']} 0",
            f"scoreboard players operation #title_goal overlimit.const = @s {spec['kill']}",
            f"scoreboard players operation #title_goal overlimit.const /= {spec['width']} overlimit.const",
            f"execute if score #title_goal overlimit.const > @s {spec['paid']} run function overlimit:title/pay_{rank}",
            "",
        ]
    )


def main() -> None:
    notes: list[str] = []
    for material in MATERIALS:
        for kind in KINDS:
            for count in (4, 5):
                table, actual = gear_table(material, kind, count)
                write_json(LOOT / "gear" / f"{material}_{kind}_{count}.json", table)
                if actual != count:
                    notes.append(f"{material} {kind} 要求{count} 実際{actual} 組{len(table['pools'][0]['entries'])}")
                else:
                    notes.append(f"{material} {kind} {count} 組{len(table['pools'][0]['entries'])}")

    write_json(LOOT / "stack" / "phoenix_8.json", stack_table("overlimit:phoenix_amulet", 8))
    write_json(LOOT / "stack" / "quiet_8.json", stack_table("overlimit:quiet_totem", 8))
    write_json(LOOT / "golden_bow.json", golden_bow())
    write_json(LOOT / "unlimited_any.json", unlimited_any())
    write_json(LOOT / "gear" / "netherite_random_5.json", random_gear("netherite", 5))
    write_json(LOOT / "roll" / "danger_10.json", roll_table(30, "overlimit:title/gear/netherite_sword_5"))
    write_json(LOOT / "roll" / "crisis_8.json", roll_table(20, "overlimit:title/gear/netherite_random_5"))
    write_json(LOOT / "roll" / "disaster_5.json", roll_table(5, "overlimit:title/gear/netherite_random_5"))
    write_json(LOOT / "roll" / "disaster_10.json", roll_table(10, "overlimit:title/gear/netherite_random_5"))

    write_json(
        ADV / "root.json",
        {
            "display": {
                "icon": {"id": "minecraft:iron_sword"},
                "title": {"translate": "overlimit.title.root"},
                "description": {"translate": "overlimit.title.desc.root"},
                "background": "minecraft:gui/advancements/backgrounds/adventure",
                "frame": "task",
                "show_toast": True,
                "announce_to_chat": False,
                "hidden": True,
            },
            "criteria": {"kill": {"trigger": "minecraft:impossible"}},
        },
    )

    for rank, spec in RANKS.items():
        write_json(ADV / f"{rank}.json", advancement(rank, spec))
        write_json(ADV / f"hook_{rank}.json", hook(rank))
        write_text(FUNC / f"grant_{rank}.mcfunction", grant_function(spec))
        write_text(FUNC / f"pay_{rank}.mcfunction", pay_function(rank, spec))
        write_text(FUNC / f"on_{rank}.mcfunction", on_function(rank, spec))
        for index, (loot, msg) in enumerate(spec["rows"], start=1):
            write_text(
                FUNC / "reward" / f"{rank}_{index}.mcfunction",
                reward_function(loot, spec["rank"], spec["color"], msg),
            )

    print("\n".join(notes))


if __name__ == "__main__":
    main()
