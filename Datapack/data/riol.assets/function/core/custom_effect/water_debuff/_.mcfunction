#> riol.assets:core/custom_effect/water_debuff/_
#
# 特殊カスタムエフェクトの処理
#
# @within function riol.assets:core/custom_effect/_

    effect clear @s saturation
    effect give @s hunger infinite 255 true
    particle minecraft:dust_color_transition{scale:0.5,from_color:[0.2,0,0.5],to_color:[0.5,0.5,1]} ~ ~1 ~ 0.2 0.5 0.2 0 10 force