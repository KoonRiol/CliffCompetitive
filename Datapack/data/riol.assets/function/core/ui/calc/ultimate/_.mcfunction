#> riol.assets:core/ui/calc/ultimate/_
#
#
#
# 

### 武器スキルのCDなどを取得

execute if entity @s[tag=inSkill.ultimate] run return run function riol.assets:core/ui/calc/ultimate/duration
execute if entity @s[tag=inCooldown.ultimate] run return run function riol.assets:core/ui/calc/ultimate/cooldown
execute if score $Ultimate_Point Temporary < $Ultimate_MaxPoint Temporary run return run function riol.assets:core/ui/calc/ultimate/charge
scoreboard players add @s Ultimate_display 1
scoreboard players operation $Tmp Temporary = @s Ultimate_display
execute if score @s Ultimate_display matches 124 run scoreboard players set @s Ultimate_display 25
scoreboard players add $Tmp Temporary 3000
execute store result storage riol_api: Tmp.ui.ultimate int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp