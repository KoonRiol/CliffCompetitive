#> riol.assets:core/weapon/002.spear/animation/weapon_skill/write/_
#
# アニメーションの反映
#
# @within function riol.assets:core/weapon/002.spear/tick

# inskillだけ攻撃速度を反映させるパターン
execute if entity @s[tag=!inSkill.weapon_skill] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation"},{type:"minecraft:constant",value:1}]} 

# 31以上だったら戻す
execute store result score $AnimationTmp Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation
execute if score $AnimationTmp Temporary matches 31.. run return run function riol.assets:core/weapon/002.spear/animation/weapon_skill/return/_
scoreboard players reset $AnimationTmp Temporary

function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/update/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData