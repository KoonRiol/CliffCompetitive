#> riol.assets:core/weapon/002.spear/tick
#
#   Tickの処理を行います。(water_spear)
#
# @within riol.assets:trigger/_

### Go!

# ストレージにアクセス
function #oh_my_dat:please

attribute @s armor modifier add riol_cc:armor 20 add_value
attribute @s armor_toughness modifier add riol_cc:armor_toughness 8 add_value

function riol.assets:core/weapon/002.spear/animation/item_swap/_
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation run function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/_

execute if entity @s[tag=inCooldown.normal_attack] run function riol.assets:core/weapon/002.spear/normal_attack/cd
execute if entity @s[tag=inCooldown.weapon_skill] run function riol.assets:core/weapon/002.spear/weapon_skill/cd
execute if entity @s[tag=inSkill.weapon_skill] run function riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/duration
execute if entity @s[tag=inCooldown.skill1] run function riol.assets:core/weapon/002.spear/skill/1/cd
execute if entity @s[tag=inSkill.skill1] run function riol.assets:core/weapon/002.spear/skill/1/duration
execute if entity @s[tag=riol.cc.002_WaterSpear.skill1.jump_absorption,tag=!riol.cc.002_WaterSpear.skill1.jump_] if predicate riol.cc:stepping_on run function riol.assets:core/weapon/002.spear/skill/1/in_ultimate/release
execute if entity @s[tag=riol.cc.002_WaterSpear.skill1.jump] run function riol.assets:core/weapon/002.spear/skill/1/in_ultimate/attack
execute if entity @s[tag=inCooldown.skill2] run function riol.assets:core/weapon/002.spear/skill/2/cd
execute if entity @s[tag=inCooldown.ultimate] run function riol.assets:core/weapon/002.spear/ultimate/cd
execute if entity @s[tag=inSkill.ultimate] run function riol.assets:core/weapon/002.spear/ultimate/duration

execute if entity @s[tag=!inCooldown.weapon_skill,tag=!inSkill.weapon_skill] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:002.spear/return/weapon
execute if entity @s[tag=inCooldown.weapon_skill] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute if entity @s[tag=inSkill.weapon_skill] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute if entity @s[tag=!inCooldown.skill1,tag=!inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:002.spear/return/_
execute if entity @s[tag=inCooldown.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute if entity @s[tag=!inCooldown.skill2,tag=!inSkill.skill2] if predicate riol.assets:weapon/002.spear/player/mainhand/geyser unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:002.spear/return/weapon
execute if entity @s[tag=inCooldown.skill2] if predicate riol.assets:weapon/002.spear/player/mainhand/geyser if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown

execute if entity @s[tag=inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear unless predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/weapon/invisible
execute if entity @s[tag=!inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/weapon/return
execute if entity @s[tag=inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim unless predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/skill1/invisible
execute if entity @s[tag=!inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/anywhere_swim if predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/skill1/return
execute if entity @s[tag=inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/geyser unless predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/skill2/invisible
execute if entity @s[tag=!inSkill.skill1] if predicate riol.assets:weapon/002.spear/player/mainhand/geyser if predicate riol.assets:weapon/view/invisible run function riol.assets:core/weapon/002.spear/skill/1/item/skill2/return

execute unless predicate riol.assets:weapon/002.spear/player/water_spear unless predicate riol.assets:weapon/002.spear/player/cursor/water_spear run loot give @s loot riol.assets:item/002.spear/weapon
execute unless predicate riol.assets:weapon/002.spear/player/anywhere_swim unless predicate riol.assets:weapon/002.spear/player/cursor/anywhere_swim run loot give @s loot riol.assets:item/002.spear/skill1
execute unless predicate riol.assets:weapon/002.spear/player/geyser unless predicate riol.assets:weapon/002.spear/player/cursor/geyser run loot give @s loot riol.assets:item/002.spear/skill2