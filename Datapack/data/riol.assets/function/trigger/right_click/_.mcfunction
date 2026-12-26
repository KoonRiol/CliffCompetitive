#> riol.assets:trigger/right_click/_
#
#   右クリックの処理を行います。
#
# @within riol.assets:trigger/_

### 右クリックの処理を行います。

function #oh_my_dat:please

execute if data entity @s SelectedItem.components."minecraft:custom_data".riol_cc.item{id:"000.Debug_stick"} run return run function riol.assets:core/weapon/000.debug/stick/skill/_
execute if data entity @s SelectedItem.components."minecraft:custom_data".riol_cc.item{id:"000.Debug_book"} run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 1 0.5

# 弓
execute if entity @s[tag=!inCooldown.weapon_skill] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow run return run function riol.assets:core/weapon/001.bow/weapon_skill/press
execute if entity @s[tag=!inCooldown.skill1,tag=!inSkill.skill1] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb run return run function riol.assets:core/weapon/001.bow/skill/1/right_click/_
execute if entity @s[tag=!inCooldown.skill2,tag=!inSkill.skill2] if predicate riol.assets:weapon/001.bow/player/mainhand/gravity run return run function riol.assets:core/weapon/001.bow/skill/2/right_click/_

# 槍
execute if entity @s[tag=!inCooldown.weapon_skill,tag=!inSkill.weapon_skill] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear run return run function riol.assets:core/weapon/002.spear/weapon_skill/_
execute if entity @s[tag=!inCooldown.skill1,tag=!inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim run return run function riol.assets:core/weapon/002.spear/skill/1/_
execute if entity @s[tag=inSkill.skill1,scores={Skill1Duration=..90}] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim run return run function riol.assets:core/weapon/002.spear/skill/1/last
execute if entity @s[tag=!inCooldown.skill2,tag=!inSkill.skill2] if predicate riol.assets:weapon/002.spear/player/mainhand/geyser run return run function riol.assets:core/weapon/002.spear/skill/2/_

tag @s remove riol.cc.trigger.right_click