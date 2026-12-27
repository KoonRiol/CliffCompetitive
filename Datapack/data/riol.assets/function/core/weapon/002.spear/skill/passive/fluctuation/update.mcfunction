#> riol.assets:core/weapon/002.spear/skill/passive/fluctuation/update
#
# 揺らぎ(層数の更新)
#
# @within 
#   function riol.assets:core/weapon/002.spear/skill/passive/hit_skill
#   function riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/hit_skill
#   function riol.assets:core/weapon/002.spear/skill/passive/add_fluctuation

# 層数の更新
execute if entity @s[tag=!inSkill.ultimate] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"},score:"_Database"},{type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:constant",value:1}]}]}
execute if entity @s[tag=inSkill.ultimate] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:add",inputs:[{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"},score:"_Database"},{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.extraStack"},score:"_Database"}]},{type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:constant",value:1}]}]}

# 強化武器スキルの倍率の加算
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.ExtraDamage_Amount set compute default float {type:"minecraft:min",inputs:[{type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.ExtraDamage_Amount"},{type:"minecraft:constant",value:1}]},{type:"minecraft:storage",storage:"riol_api:",path:"_Database.WaterSpear.weaponSkill.extra.max"}]}

# 攻撃速度の加算
execute store result storage riol_api: Tmp.ID int 1 run scoreboard players get @s OhMyDatID
execute if entity @s[tag=inSkill.ultimate] as @e[tag=riol.cc.002_WaterSpear.skill2.summon_entity] run function riol.assets:core/weapon/002.spear/skill/2/add_attackspeed
data remove storage riol_api: Tmp