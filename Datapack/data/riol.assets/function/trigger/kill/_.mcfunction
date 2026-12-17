#> riol.assets:trigger/kill/_
#
#   倒したときの処理をします。
#
# @within riol.assets:trigger/_

### go!

function #oh_my_dat:please

execute if entity @s[tag=riol.cc.weapon.bow] run function riol.assets:core/weapon/001.bow/skill/passive/kill

tag @s remove riol.cc.trigger.kill