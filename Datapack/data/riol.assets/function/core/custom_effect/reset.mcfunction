#> riol.assets:core/custom_effect/reset
#
# 特殊カスタムエフェクトの処理(リセット)
#

    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"invincible",deathReset:1b}] run effect clear @s resistance
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity",deathReset:1b}] run attribute @s minecraft:gravity modifier remove riol_api:low_gravity
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity",deathReset:1b}] run effect clear @s slow_falling
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"waterDebuff",deathReset:1b}] run effect clear @s hunger