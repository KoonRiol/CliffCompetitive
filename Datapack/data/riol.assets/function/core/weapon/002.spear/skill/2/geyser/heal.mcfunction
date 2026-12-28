#> riol.assets:core/weapon/002.spear/skill/2/geyser/heal
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/attack
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/attack

    function riol.cc:core/damage/once_hit/_
    execute if data storage riol_api: DamageAPI{DamageCancel:1b} run return run data remove storage riol_api: DamageAPI.DamageCancel

    # 体力を回復
    data modify storage riol_api: Calc.A set from storage riol_api: DamageAPI.Argument.Damage
    execute if entity @s[tag=!inSkill.ultimate] run data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.skill2.heal_strength
    execute if entity @s[tag=inSkill.ultimate] run data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.skill2.ultimate.heal_strength
    data modify storage riol_api: HealAPI.Argument.Amount set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    function riol.cc:core/player/health/heal/_
    data remove storage riol_api: HealAPI
