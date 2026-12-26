#> riol.assets:core/weapon/002.spear/skill/2/geyser/attack/attack
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop

    # 必要な引数を設定
    function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WaterSpear._baseAttack
    execute if entity @a[tag=riol.cc.owner,tag=!inSkill.ultimate] run data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.skill2.damage
    execute if entity @a[tag=riol.cc.owner,tag=inSkill.ultimate] run data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.skill2.ultimate.damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.MultiHitBlock set value 1b
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 1b
    data modify storage riol_api: DamageAPI.Argument.HurtTag set value 1b
    # オーナーを探索し、その人のバフを参照する。
    execute as @a[tag=riol.cc.owner,limit=1,sort=nearest] run function riol.cc:core/damage/attacker_buff/_

    # 回復を実行
    execute as @a[tag=riol.cc.target,tag=riol.cc.owner] run function riol.assets:core/weapon/002.spear/skill/2/geyser/heal

    # 攻撃を実行
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner] at @s run function riol.cc:core/damage/_

    # 攻撃できていたらhitパッシブを発動
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner,tag=riol.cc.isHurtTag] as @a[tag=riol.cc.owner] run function riol.assets:core/weapon/002.spear/skill/passive/add_fluctuation
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner,tag=riol.cc.isHurtTag] as @a[tag=riol.cc.owner] run function riol.assets:core/weapon/002.spear/skill/2/geyser/add_ultimate
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.owner] at @s run playsound minecraft:block.bubble_column.whirlpool_inside master @s ~ ~ ~ 1 2
    data remove storage riol_api: DamageAPI
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.isHurtTag] remove riol.cc.isHurtTag
