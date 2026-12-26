#> riol.assets:core/custom_effect/low_gravity/remove
#
# 特殊カスタムエフェクトの処理
#
# @within function riol.assets:core/custom_effect/_

    attribute @s minecraft:gravity modifier remove riol_api:low_gravity
    effect clear @s slow_falling
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity"}]