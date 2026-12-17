#> riol.assets:core/ui/calc/weapon_skill/duration
#
#
#
# @within function riol.assets:core/ui/calc/weapon_skill/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s WeaponSkillDuration
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $WeaponSkill_Duration Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 2000
execute store result storage riol_api: Tmp.ui.weapon_skill int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

execute if score @s WeaponSkill_display matches ..25 run scoreboard players set @s WeaponSkill_display 25
scoreboard players add @s WeaponSkill_display 1
scoreboard players operation $Tmp Temporary = @s WeaponSkill_display
execute if score @s WeaponSkill_display matches 123 run scoreboard players set @s WeaponSkill_display 25
scoreboard players add $Tmp Temporary 3975
execute store result storage riol_api: Tmp.ui.weapon_skill_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp