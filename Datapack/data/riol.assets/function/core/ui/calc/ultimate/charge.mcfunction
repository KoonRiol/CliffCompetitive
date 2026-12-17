#> riol.assets:core/ui/calc/ultimate/charge
#
#
#
# @within function riol.assets:core/ui/calc/ultimate/_

### 必殺技チャージの表示
scoreboard players operation $Tmp Temporary = $Ultimate_Point Temporary
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $WindBow.useUltimatePoint _Database
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s Ultimate_display
execute store result storage riol_api: Tmp.ui.ultimate int 1 run scoreboard players get $Tmp Temporary
#tellraw @a [{storage:"riol_api:",nbt:"Tmp.ui"},"A",{score:{name:"$Tmp",objective:Temporary}}]
scoreboard players reset $Tmp