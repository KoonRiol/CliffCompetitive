#> riol.assets:trigger/jump/_
#
#   ジャンプ時の処理を行います。
#
# @within riol.assets:trigger/_

### ジャンプ時の処理を行います。

function #oh_my_dat:please
execute if entity @s[tag=riol.cc.weapon.spear,tag=inSkill.skill1,tag=inSkill.ultimate,tag=!riol.cc.002_WaterSpear.skill1.jump_absorption] if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] at @s run function riol.assets:core/weapon/002.spear/skill/1/in_ultimate/jump