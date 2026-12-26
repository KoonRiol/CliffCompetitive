#> riol.assets:trigger/tick/_
#
#   Tickの処理を行います。
#
# @within riol.assets:trigger/_

### Tickの処理を行います。

# ストレージにアクセス
function #oh_my_dat:please

execute if entity @s[tag=riol.cc.000debug_stick.projectile_skill] run function riol.assets:core/weapon/000.debug/stick/skill/tick/_
execute if entity @s[tag=inSkill.normal_attack,tag=riol.cc.weapon.debug_book] run function riol.assets:core/weapon/000.debug/book/normal_attack/tick
execute if entity @s[tag=inCooldown.normal_attack,tag=riol.cc.weapon.debug_book] run function riol.assets:core/weapon/000.debug/book/normal_attack/cd
execute if entity @s[tag=riol.cc.001_Bow.skill1.proje.set] run function riol.assets:core/visual/view/bow/skill1/proje_tick
execute if entity @s[tag=riol.cc.001_Bow.skill1.proje] run function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/_
execute if entity @s[tag=riol.cc.001_Bow.skill2.proje.set] run function riol.assets:core/visual/view/bow/skill2/proje_tick_tp
execute if entity @s[tag=riol.cc.001_Bow.skill2.proje] run function riol.assets:core/visual/view/bow/skill2/proje_tick
execute if entity @s[tag=riol.cc.002_WaterSpear.skill2.summon_entity] run function riol.assets:core/weapon/002.spear/skill/2/geyser/tick
