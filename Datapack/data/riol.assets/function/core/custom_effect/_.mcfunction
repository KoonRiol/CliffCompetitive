#> riol.assets:core/custom_effect/_
#
# 特殊カスタムエフェクトの処理
#
# @within function riol.cc:core/post/_

    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity"}] run function riol.assets:core/custom_effect/low_gravity/_
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity"}] if entity @s[tag=!riol.cc.low_gravity.protect] if predicate riol.cc:stepping_on run function riol.assets:core/custom_effect/low_gravity/remove
    tag @s remove riol.cc.low_gravity.protect
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"waterDebuff"}] at @s run function riol.assets:core/custom_effect/water_debuff/_