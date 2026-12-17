#> riol.assets:api/add_damage/write
#
#
#
# @within function riol.cc:core/damage/damage_write/add/attacker

## 追加のダメージを与える
function #oh_my_dat:please
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"whirlWind"}] run function riol.assets:core/weapon/001.bow/ultimate/whirlwind/write
