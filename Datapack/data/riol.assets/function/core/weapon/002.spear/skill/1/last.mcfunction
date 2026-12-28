#> riol.assets:core/weapon/002.spear/skill/1/last
#
#
# @within
#   function riol.assets:trigger/right_click/_

### スキル1の解除
    
    tag @s remove riol.cc.002_WaterSpear.skill2.jump
    tag @s remove riol.cc.002_WaterSpear.skill1.jump

    data modify storage riol_api: AbsorptionAPI.Argument.Amount set value -5f
    execute if entity @s[tag=riol.cc.002_WaterSpear.skill1.jump_absorption] run function riol.cc:core/player/absorption/_
    data remove storage riol_api: AbsorptionAPI
    tag @s remove riol.cc.002_WaterSpear.skill1.jump_absorption

    effect clear @s minecraft:invisibility

    attribute @s minecraft:movement_speed modifier remove riol.assets:anywhere_swim
    attribute @s minecraft:step_height modifier remove riol.assets:anywhere_swim

    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"潜水の防御力バフ"}]
    tag @s add inCooldown.skill1
    scoreboard players set @s Skill1CD 100
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD set value 100
    tag @s remove inSkill.skill1
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration
    scoreboard players reset @s Skill1Duration
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:max",inputs:[{type:"minecraft:constant",value:0},{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},right:{type:"minecraft:constant",value:3}}]}
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation",value:0}]
    
    playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.5 2 1
    playsound minecraft:entity.player.splash.high_speed master @a ~ ~ ~ 2 2 0
    execute rotated ~ 0 positioned ~ ~1 ~ run function riol.assets:core/visual/view/spear/skill1/last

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
    execute positioned ~-2 ~-2 ~-2 as @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,dx=3,dy=3,dz=3,tag=!riol.cc.protect,sort=nearest] run tag @s add riol.cc.target
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run tag @s remove riol.cc.002_WaterSpear.skill1.jump

    # 攻撃できていたらhitパッシブを発動
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function #oh_my_dat:please
    execute if entity @s[tag=!inSkill.ultimate] if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/002.spear/skill/passive/hit_skill
    execute if entity @s[tag=inSkill.ultimate] if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/hit_skill

    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target] at @s run function riol.cc:core/damage/_
    data remove storage riol_api: DamageAPI

    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target