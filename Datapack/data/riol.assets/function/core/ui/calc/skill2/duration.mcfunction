#> riol.assets:core/ui/calc/skill2/duration
#
#
#
# @within function riol.assets:core/ui/calc/skill2/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s Skill2Duration
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Skill2_Duration Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 2000
execute store result storage riol_api: Tmp.ui.skill2 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

execute if score @s Skill2_display matches ..25 run scoreboard players set @s Skill2_display 25
scoreboard players add @s Skill2_display 1
scoreboard players operation $Tmp Temporary = @s Skill2_display
execute if score @s Skill2_display matches 123 run scoreboard players set @s Skill2_display 25
scoreboard players add $Tmp Temporary 3975
execute store result storage riol_api: Tmp.ui.skill2_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp