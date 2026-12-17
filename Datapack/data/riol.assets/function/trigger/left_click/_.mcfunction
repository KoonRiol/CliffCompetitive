#> riol.assets:trigger/left_click/_
#
#   左クリックの処理を行います。
#
# @within riol.assets:trigger/_

### 左クリックの処理を行います。

function #oh_my_dat:please

execute if items entity @s weapon.mainhand stick[minecraft:custom_data~{riol_cc:{item:{id:"000.Debug_stick"}}}] run return run function riol.assets:core/weapon/000.debug/stick/normal_attack/_
execute if items entity @s weapon.mainhand book[minecraft:custom_data~{riol_cc:{item:{id:"000.Debug_book"}}}] if entity @s[tag=!inCooldown.normal_attack,tag=!inSkill.normal_attack] run return run function riol.assets:core/weapon/000.debug/book/normal_attack/_

# 弓
execute if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow if entity @s[tag=!inCooldown.normal_attack,tag=!inSkill.normal_attack] run return run function riol.assets:core/weapon/001.bow/normal_attack/_
execute if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb if entity @s[tag=inSkill.skill1] run return run function riol.assets:core/weapon/001.bow/skill/1/left_click/use
execute if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb if entity @s[tag=!inCooldown.skill1] run return run function riol.assets:core/weapon/001.bow/skill/1/left_click/_
execute if predicate riol.assets:weapon/001.bow/player/mainhand/gravity if entity @s[tag=!inCooldown.skill2,tag=!inSkill.skill2] if predicate riol.cc:is_sneaking run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/is_sneak
execute if predicate riol.assets:weapon/001.bow/player/mainhand/gravity if entity @s[tag=!inCooldown.skill2,tag=!inSkill.skill2] run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/_

# 槍
execute if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if entity @s[tag=!inCooldown.normal_attack,tag=!inSkill.normal_attack] run return run function riol.assets:core/weapon/002.spear/normal_attack/_

execute if items entity @s weapon.mainhand *[minecraft:custom_data~{riol_cc:{item:{id:"000.Debug_book"}}}] run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 1 0.5
tag @s remove riol.cc.trigger.left_click