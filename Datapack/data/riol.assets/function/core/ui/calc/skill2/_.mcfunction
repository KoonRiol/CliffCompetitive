#> riol.assets:core/ui/calc/skill2/_
#
#
#
# 

### 武器スキルのCDなどを取得

execute if entity @s[tag=inSkill.skill2] run return run function riol.assets:core/ui/calc/skill2/duration
execute if entity @s[tag=inCooldown.skill2] run return run function riol.assets:core/ui/calc/skill2/cooldown
scoreboard players add @s Skill2_display 1
scoreboard players operation $Tmp Temporary = @s Skill2_display
execute if score @s Skill2_display matches 124 run scoreboard players set @s Skill2_display 25
scoreboard players add $Tmp Temporary 3000
execute store result storage riol_api: Tmp.ui.skill2 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp