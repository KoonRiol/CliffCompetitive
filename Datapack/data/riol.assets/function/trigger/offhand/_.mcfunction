#> riol.assets:trigger/offhand/_
#
#   オフハンドに持った時の処理をします。
#
# @within riol.assets:trigger/_

### するでー

function #oh_my_dat:please

execute store result score $Ultimate_Point Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
execute unless score $runUltimate Temporary matches 0 if entity @s[predicate=riol.assets:weapon/001.bow/player/offhand/wind_bow] if score $Ultimate_Point Temporary >= $WindBow.useUltimatePoint _Database if entity @s[tag=!inSkill.ultimate,tag=!inCooldown.ultimate] store result score $runUltimate Temporary run function riol.assets:core/weapon/001.bow/ultimate/_
execute unless score $runUltimate Temporary matches 0 if entity @s[predicate=riol.assets:weapon/002.spear/player/offhand/water_spear] if score $Ultimate_Point Temporary >= $WaterSpear.useUltimatePoint _Database if entity @s[tag=!inSkill.ultimate,tag=!inCooldown.ultimate] store result score $runUltimate Temporary run function riol.assets:core/weapon/002.spear/ultimate/_
scoreboard players reset $Ultimate_Point Temporary
scoreboard players reset $runUltimate Temporary

execute if entity @s[tag=inSkill.ultimate,predicate=riol.assets:weapon/001.bow/player/offhand/wind_bow] run function riol.assets:core/weapon/001.bow/ultimate/spyglass/_
execute if entity @s[predicate=riol.assets:weapon/001.bow/player/offhand/wind_bomb] run return run item replace entity @s weapon.offhand with air
execute if entity @s[predicate=riol.assets:weapon/001.bow/player/offhand/gravity] run return run item replace entity @s weapon.offhand with air

function riol.assets:trigger/offhand/item_swap