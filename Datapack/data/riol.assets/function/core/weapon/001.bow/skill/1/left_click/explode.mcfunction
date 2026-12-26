#> riol.assets:core/weapon/001.bow/skill/1/left_click/explode
#
# 爆発の見た目やダメージ、ノックバックを処理します

# @within 
#   function riol.assets:core/weapon/001.bow/skill/1/left_click/check

    # 音と見た目
    particle minecraft:gust ^ ^ ^ 0.5 0.5 0.5 1 5 force
    playsound entity.wind_charge.wind_burst master @a[tag=!riol.cc.owner] ~ ~ ~ 1 1 0
    playsound entity.wind_charge.wind_burst master @a[tag=riol.cc.owner] ~ ~ ~ 1 1 0.2

    # 自身を爆発の中心に設定
    tag @s add riol.cc.attacker
    tag @s add riol.cc.explode

    tag @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,tag=!riol.cc.protect,distance=..5] add riol.cc.target

    # 必要な引数を設定
    data modify storage riol_api: CustomEffects.Argument.value set value 15.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 500i
    data modify storage riol_api: CustomEffects.Argument.name set value "鎧砕き"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "defenseDown"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @a[tag=riol.cc.owner,limit=1] OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.isOwner set value 1b
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 0b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    # 防御力低下を命中した相手に付与
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner] run function riol.cc:core/custom_effect/add

    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WindBow._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.skill1.damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Wind"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 1b
    execute as @a[tag=riol.cc.owner,limit=1,sort=nearest] run function riol.cc:core/damage/attacker_buff/_
    # 命中した相手にダメージ
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner] at @s run function riol.cc:core/damage/_

    # 必要な引数を設定して、爆発APIを実行。
    data modify storage riol_api: Calc.pos set from entity @s Pos
    data modify storage riol_api: Calc.range set value 4.0f
    data modify storage riol_api: Calc.power set from storage riol_api: _Database.WindBow.skill1.impulse
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.attacker,tag=!riol.cc.owner] at @s run function riol.cc:core/explode/_
    data modify storage riol_api: Calc.power set from storage riol_api: _Database.WindBow.skill1.impulse2
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.attacker,tag=riol.cc.owner] at @s run function riol.cc:core/explode/_
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.owner,tag=riol.cc.target] add riol.cc.fallprotect
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.owner,tag=riol.cc.target,limit=1] run attribute @s fall_damage_multiplier modifier add riol_api:explode_fall_damage -0.95 add_multiplied_total
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.owner,tag=riol.cc.target,limit=1] run attribute @s safe_fall_distance modifier add riol_api:explode_fall_damage_block 3 add_value


    # リセット
    data remove storage riol_api: Calc
    data remove storage riol_api: DamageAPI
    data remove storage riol_api: CustomEffects
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @s[tag=riol.cc.explode] remove riol.cc.explode
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target
    tag @a[tag=riol.cc.owner] remove riol.cc.owner
    kill @s