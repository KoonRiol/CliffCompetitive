#> riol.assets:core/ui/calc/weapon_skill/cooldown
#
#
#
# @within function riol.assets:core/ui/calc/weapon_skill/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s WeaponSkillCD
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $WeaponSkill_CD Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s WeaponSkill_display
execute store result storage riol_api: Tmp.ui.weapon_skill int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp