#> riol.assets:core/custom_effect/zero_duration
#
# 特殊カスタムエフェクトの処理(リセット)
#

    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"invincible",duration:{_:0}}] run effect clear @s resistance
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity",duration:{_:0}}] run attribute @s minecraft:gravity modifier remove riol_api:low_gravity
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity",duration:{_:0}}] run effect clear @s slow_falling
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"spear_lowGravity_trigger",duration:{_:0}}] at @s run function riol.assets:core/custom_effect/low_gravity/add
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"waterDebuff",duration:{_:0}}] run effect clear @s hunger