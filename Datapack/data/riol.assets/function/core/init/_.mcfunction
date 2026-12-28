#> riol.assets:core/init/_
#
#   武器取得時の初期化処理を行います
#

# remove
scoreboard players reset @s NormalAttackDuration
scoreboard players reset @s NormalAttackCD
scoreboard players reset @s NormalAttackCD_mtick
scoreboard players reset @s Skill1Duration
scoreboard players reset @s Skill1CD
scoreboard players reset @s Skill1CD_mtick
scoreboard players reset @s Skill2Duration
scoreboard players reset @s Skill2CD
scoreboard players reset @s Skill2CD_mtick
scoreboard players reset @s UltimateDuration
scoreboard players reset @s UltimateCD
scoreboard players reset @s UltimateCD_mtick
scoreboard players reset @s SkillTick
tag @s remove riol.cc.trigger.tick
tag @s remove riol.cc.trigger.press_right_click
tag @s remove riol.cc.sound
tag @s remove inCooldown.normal_attack
tag @s remove inCooldown.skill1
tag @s remove inCooldown.skill2
tag @s remove inCooldown.weapon_skill
tag @s remove inCooldown.ultimate
tag @s remove inSkill.normal_attack
tag @s remove inSkill.skill1
tag @s remove inSkill.skill2
tag @s remove inSkill.weapon_skill
tag @s remove inSkill.ultimate
tag @s remove riol.cc.weapon.bow
tag @s remove riol.cc.weapon.spear
tag @s remove riol.cc.weapon.sword
tag @s remove riol.cc.weapon.blade
tag @s remove riol.cc.weapon.gunblade
effect clear @s invisibility
tag @s remove riol.cc.002_WaterSpear.skill2.jump
tag @s remove riol.cc.002_WaterSpear.skill1.jump
tag @s remove riol.cc.002_WaterSpear.skill1.jump_
tag @s remove riol.cc.002_WaterSpear.skill1.jump_absorption
attribute @s minecraft:movement_speed modifier remove riol.assets:anywhere_swim
attribute @s minecraft:step_height modifier remove riol.assets:anywhere_swim
attribute @s armor modifier remove riol_cc:armor
attribute @s armor_toughness modifier remove riol_cc:armor_toughness

   # 召喚物を削除
   execute store result storage riol_api: Tmp.ID int 1 run scoreboard players get @s OhMyDatID
   execute as @e[tag=riol.cc.projectile] run function riol.cc:core/owner_check/check_projectile with storage riol_api: Tmp
   execute as @e[tag=riol.cc.summon_entity] run function riol.cc:core/owner_check/check_summon_entity with storage riol_api: Tmp
   execute as @e[tag=riol.cc.check_entity] on passengers run kill @s
   kill @e[tag=riol.cc.check_entity]
   data remove storage riol_api: Tmp

# ストレージにアクセス
function #oh_my_dat:please
# 自分の武器データを削除
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData

# idを代入して実行
execute store result storage riol_api: Tmp.id int 1 run scoreboard players get @s OhMyDatID
execute as @e[scores={OhMyDatID=1..}] run function riol.assets:core/init/custom_effects with storage riol_api: Tmp

# ないない
data remove storage riol_api: Tmp