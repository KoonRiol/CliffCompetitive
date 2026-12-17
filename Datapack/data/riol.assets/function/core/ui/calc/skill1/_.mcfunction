#> riol.assets:core/ui/calc/skill1/_
#
#
#
# 

### 武器スキルのCDなどを取得

execute if entity @s[tag=inSkill.skill1] run return run function riol.assets:core/ui/calc/skill1/duration
execute if entity @s[tag=inCooldown.skill1] run return run function riol.assets:core/ui/calc/skill1/cooldown
scoreboard players add @s Skill1_display 1
scoreboard players operation $Tmp Temporary = @s Skill1_display
execute if score @s Skill1_display matches 124 run scoreboard players set @s Skill1_display 25
scoreboard players add $Tmp Temporary 3000
execute store result storage riol_api: Tmp.ui.skill1 int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp