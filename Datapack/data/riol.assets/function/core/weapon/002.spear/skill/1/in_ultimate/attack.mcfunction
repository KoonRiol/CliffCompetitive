#> riol.assets:core/weapon/002.spear/skill/1/in_ultimate/attack
#
#
# @within
#   function riol.assets:core/weapon/002.spear/tick


### 実行

    tag @s remove riol.cc.002_WaterSpear.skill1.jump_

    # 攻撃者を設定
    tag @s add riol.cc.attacker
    # 引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WaterSpear._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.skill1.damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "002.Spear.JumpAttack"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 1b
    function riol.cc:core/damage/attacker_buff/_
    
    # 範囲で攻撃
    execute positioned ~-1.5 ~-1.5 ~-1.5 as @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,dx=2,dy=2,dz=2,tag=!riol.cc.protect,sort=nearest] run tag @s add riol.cc.target_
    tag @e[tag=riol.cc.target_,limit=1,sort=nearest] add riol.cc.target
    execute if entity @e[tag=riol.cc.target] run tag @s remove riol.cc.002_WaterSpear.skill1.jump

    # 攻撃できていたらhitパッシブを発動
    execute if entity @e[tag=riol.cc.target] run function #oh_my_dat:please
    execute if entity @e[tag=riol.cc.target] if entity @s[tag=!inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/add_ultmate_point
    execute if entity @e[tag=riol.cc.target] if entity @s[tag=inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/add_ultmate_point
    execute if entity @e[tag=riol.cc.target] if entity @s[tag=riol.cc.002_WaterSpear.skill2.jump] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:max",inputs:[{type:"minecraft:constant",value:0},{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},right:{type:"minecraft:constant",value:1}}]}
    execute if entity @e[tag=riol.cc.target] if entity @s[tag=riol.cc.002_WaterSpear.skill2.jump] run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation",value:0i}]
    execute if entity @e[tag=riol.cc.target] if entity @s[tag=riol.cc.002_WaterSpear.skill2.jump] run tag @s remove riol.cc.002_WaterSpear.skill2.jump

    execute as @e[tag=riol.cc.target] at @s run function riol.cc:core/damage/_
    data remove storage riol_api: DamageAPI

    # リセット
    tag @e[tag=riol.cc.target_] remove riol.cc.target_
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[tag=riol.cc.target] remove riol.cc.target