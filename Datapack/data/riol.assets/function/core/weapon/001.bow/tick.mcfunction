#> riol.assets:core/weapon/001.bow/tick
#
#   Tickの処理を行います。(wind_bow)
#
# @within riol.assets:trigger/_

### Go!

# ストレージにアクセス
function #oh_my_dat:please

attribute @s armor modifier add riol_cc:armor 20 add_value
attribute @s armor_toughness modifier add riol_cc:armor_toughness 8 add_value

execute if entity @s[tag=inCooldown.normal_attack] run function riol.assets:core/weapon/001.bow/normal_attack/cd
execute if entity @s[tag=inCooldown.weapon_skill] run function riol.assets:core/weapon/001.bow/weapon_skill/cd
execute if entity @s[tag=inCooldown.skill1] run function riol.assets:core/weapon/001.bow/skill/1/cd
execute if entity @s[tag=inCooldown.skill2] run function riol.assets:core/weapon/001.bow/skill/2/cd
execute if entity @s[tag=inSkill.skill1] run function riol.assets:core/weapon/001.bow/skill/1/left_click/duration
execute if entity @s[tag=inSkill.skill2,tag=!inSkill.skill2_left_click] run function riol.assets:core/weapon/001.bow/skill/2/right_click/duration
execute if entity @s[tag=inSkill.skill2,tag=inSkill.skill2_left_click] run function riol.assets:core/weapon/001.bow/skill/2/left_click/duration
execute if entity @s[tag=inSkill.skill1,predicate=riol.cc:is_sneaking] unless predicate riol.cc:stepping_on run function riol.assets:core/weapon/001.bow/skill/1/left_click/use
execute if entity @s[tag=inSkill.weapon_skill] unless predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow run function riol.assets:core/weapon/001.bow/weapon_skill/cancel
execute if entity @s[tag=inSkill.weapon_skill,tag=!inSkill.ultimate] run function riol.assets:core/weapon/001.bow/weapon_skill/_
execute if entity @s[tag=inSkill.weapon_skill,tag=inSkill.ultimate] run function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/tick

execute if entity @s[tag=!inSkill.weapon_skill] if items entity @s weapon.mainhand emerald[minecraft:item_model="riol.cc:001.wind_bow/weapon/weapon_skill"] run function riol.assets:core/weapon/001.bow/animation/weapon_skill/return/mainhand
execute if entity @s[tag=!inSkill.weapon_skill] if items entity @s player.cursor emerald[minecraft:item_model="riol.cc:001.wind_bow/weapon/weapon_skill"] run function riol.assets:core/weapon/001.bow/animation/weapon_skill/return/cursor
execute if entity @s[tag=!inCooldown.weapon_skill] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
execute if entity @s[tag=inCooldown.weapon_skill] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute if entity @s[tag=!inCooldown.skill1] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
execute if entity @s[tag=inCooldown.skill1] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute if entity @s[tag=!inCooldown.skill2] if predicate riol.assets:weapon/001.bow/player/mainhand/gravity unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
execute if entity @s[tag=inCooldown.skill2] if predicate riol.assets:weapon/001.bow/player/mainhand/gravity if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:is_cooldown
execute unless predicate riol.assets:weapon/001.bow/player/wind_bow unless predicate riol.assets:weapon/001.bow/player/cursor/wind_bow run loot give @s loot riol.assets:item/001.bow/weapon
execute unless predicate riol.assets:weapon/001.bow/player/wind_bomb unless predicate riol.assets:weapon/001.bow/player/cursor/wind_bomb run loot give @s loot riol.assets:item/001.bow/skill1
execute unless predicate riol.assets:weapon/001.bow/player/gravity unless predicate riol.assets:weapon/001.bow/player/cursor/gravity run loot give @s loot riol.assets:item/001.bow/skill2