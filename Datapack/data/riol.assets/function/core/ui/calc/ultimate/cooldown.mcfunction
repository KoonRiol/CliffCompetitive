#> riol.assets:core/ui/calc/ultimate/cooldown
#
#
#
# @within function riol.assets:core/ui/calc/ultimate/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s UltimateCD
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Ultimate_CD Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 5000
scoreboard players reset @s Ultimate_display
execute store result storage riol_api: Tmp.ui.ultimate int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

### 必殺技チャージの表示
scoreboard players operation $Tmp Temporary = $Ultimate_Point Temporary
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $WindBow.useUltimatePoint _Database
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s Ultimate_display
execute store result storage riol_api: Tmp.ui.ultimate_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp