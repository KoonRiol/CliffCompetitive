#> riol.assets:core/ui/calc/ultimate/duration
#
#
#
# @within function riol.assets:core/ui/calc/ultimate/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s UltimateDuration
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Ultimate_Duration Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 2000
execute store result storage riol_api: Tmp.ui.ultimate int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

execute if score @s Ultimate_display matches ..25 run scoreboard players set @s Ultimate_display 25
scoreboard players add @s Ultimate_display 1
scoreboard players operation $Tmp Temporary = @s Ultimate_display
execute if score @s Ultimate_display matches 123 run scoreboard players set @s Ultimate_display 25
scoreboard players add $Tmp Temporary 3975
execute store result storage riol_api: Tmp.ui.ultimate_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp