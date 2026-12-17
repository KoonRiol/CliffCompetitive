#> riol.assets:core/ui/calc/skill2/cooldown
#
#
#
# @within function riol.assets:core/ui/calc/skill2/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s Skill2CD
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Skill2_CD Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s Skill2_display
execute store result storage riol_api: Tmp.ui.skill2 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp