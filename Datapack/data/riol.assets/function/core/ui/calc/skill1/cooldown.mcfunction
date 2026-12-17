#> riol.assets:core/ui/calc/skill1/cooldown
#
#
#
# @within function riol.assets:core/ui/calc/skill1/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s Skill1CD
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Skill1_CD Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s Skill1_display
execute store result storage riol_api: Tmp.ui.skill1 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp