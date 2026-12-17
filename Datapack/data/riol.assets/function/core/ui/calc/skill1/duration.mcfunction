#> riol.assets:core/ui/calc/skill1/duration
#
#
#
# @within function riol.assets:core/ui/calc/skill1/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s Skill1Duration
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Skill1_Duration Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 2000
execute store result storage riol_api: Tmp.ui.skill1 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

execute if score @s Skill1_display matches ..25 run scoreboard players set @s Skill1_display 25
scoreboard players add @s Skill1_display 1
scoreboard players operation $Tmp Temporary = @s Skill1_display
execute if score @s Skill1_display matches 123 run scoreboard players set @s Skill1_display 25
scoreboard players add $Tmp Temporary 3975
execute store result storage riol_api: Tmp.ui.skill1_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp