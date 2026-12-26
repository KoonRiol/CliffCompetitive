#> riol.assets:core/custom_effect/low_gravity/add
#
# 特殊カスタムエフェクトの処理
#
# @within function riol.assets:core/custom_effect/zero_duration


    item replace entity @s saddle with air
    tp @s ~ ~ ~ ~ ~
    tag @s add riol.cc.low_gravity.protect
    # デバフ付与
    data modify storage riol_api: CustomEffects.Argument.value set value 0.8f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 60i
    data modify storage riol_api: CustomEffects.Argument.name set value "低重力"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "lowGravity"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects