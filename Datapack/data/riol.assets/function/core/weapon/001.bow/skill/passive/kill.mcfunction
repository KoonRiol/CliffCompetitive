#> riol.assets:core/weapon/001.bow/skill/passive/kill
#
#   パッシブスキル(キル時)
#
#

    # 無敵エフェクトを自分に追加
    data modify storage riol_api: CustomEffects.Argument.value set value 100.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 40i
    data modify storage riol_api: CustomEffects.Argument.name set value "invincible"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "damageMitigation"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects

    # ダメージ軽減エフェクトを自分に追加
    data modify storage riol_api: CustomEffects.Argument.value set value 50.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 300i
    data modify storage riol_api: CustomEffects.Argument.name set value "防護"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "damageMitigation"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects

    # 体力を回復
    data modify storage riol_api: HealAPI.Argument.Amount set value 6f
    function riol.cc:core/player/health/heal/_
    data remove storage riol_api: HealAPI