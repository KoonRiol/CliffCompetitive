#> riol.assets:core/weapon/002.spear/tick
#
#   Tickの処理を行います。(wind_bow)
#
# @within riol.assets:trigger/_

### Go!

# ストレージにアクセス
function #oh_my_dat:please

attribute @s armor modifier add riol_cc:armor 20 add_value
attribute @s armor_toughness modifier add riol_cc:armor_toughness 8 add_value

execute if entity @s[tag=inCooldown.normal_attack] run function riol.assets:core/weapon/002.spear/normal_attack/cd

execute if entity @s[tag=!inCooldown.weapon_skill] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow unless predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
execute if entity @s[tag=inCooldown.weapon_skill] if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow if predicate riol.assets:consumable run item modify entity @s weapon.mainhand riol.assets:001.bow/is_cooldown
execute unless predicate riol.assets:weapon/002.spear/player/water_spear unless predicate riol.assets:weapon/002.spear/player/cursor/water_spear run loot give @s loot riol.assets:item/002.spear/weapon