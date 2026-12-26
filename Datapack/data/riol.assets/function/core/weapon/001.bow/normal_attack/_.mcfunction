#> riol.assets:core/weapon/001.bow/normal_attack/_
#
# 通常攻撃
#
#

### 通常攻撃を実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WindBow._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.normalAttack
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "NormalAttack"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "NormalAttack"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Wind"
    data modify storage riol_api: DamageAPI.Argument.ExactLocation set value 1b
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 1b
    function riol.cc:core/damage/attacker_buff/_
    # デバフもね
    data modify storage riol_api: CustomEffects.Argument.value set value 50.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 600i
    data modify storage riol_api: CustomEffects.Argument.name set value "脆弱"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "receivedDamage"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.isOwner set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.normal_attack
    scoreboard players set @s NormalAttackCD 30
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD set value 30

    # 再帰でデバフ判定と攻撃
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/normal_attack/loop
    scoreboard players reset $Distance Temporary
    data remove storage riol_api: CustomEffects
    data remove storage riol_api: DamageAPI

    # 天賦を発動
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function #oh_my_dat:please
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/001.bow/skill/passive/hit

    # 音を鳴らす
    function riol.assets:core/visual/sound/bow/normal_attack/shoot

    # TP待機中だったら発火
    execute if entity @s[tag=inSkill.skill2_left_click] if score @s Skill2Duration matches 9.. run playsound entity.warden.sonic_charge master @s ~ ~ ~ 2 2 1
    execute if entity @s[tag=inSkill.skill2_left_click] if score @s Skill2Duration matches 9.. run scoreboard players set @s Skill2Duration 8

    
    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target