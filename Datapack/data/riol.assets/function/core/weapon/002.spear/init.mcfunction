#> riol.assets:core/weapon/002.spear/init
#
#   死亡時の初期化処理を行います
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

# ストレージにアクセス
function #oh_my_dat:please
# 自分の武器データを削除
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData

# idを代入して実行
tag @s add riol.cc.death_init
execute store result storage riol_api: Tmp.id int 1 run scoreboard players get @s OhMyDatID
execute as @e[scores={OhMyDatID=1..},tag=!riol.cc.death_init] run function riol.assets:core/init/custom_effects with storage riol_api: Tmp
tag @s remove riol.cc.death_init

# ないない
data remove storage riol_api: Tmp