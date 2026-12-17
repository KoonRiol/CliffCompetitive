#> riol.assets:api/add_damage/damage_indicator
#
#
#
# @within function riol.cc:core/damage/damage_indicator/_

## 

## ホルダー番号0 旋風ダメージ
execute if score $addDamage_holder Temporary matches 0 run function riol.assets:core/weapon/001.bow/ultimate/whirlwind/damage_indicator

scoreboard players reset $addDamage_holder Temporary
