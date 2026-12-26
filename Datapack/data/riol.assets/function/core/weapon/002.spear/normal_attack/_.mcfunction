#> riol.assets:core/weapon/002.spear/normal_attack/_
#
# 通常攻撃
#
#

### 通常攻撃を実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker


    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WaterSpear._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.normalAttack.damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "NormalAttack"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "Skill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 0b
    function riol.cc:core/damage/attacker_buff/_
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.normal_attack
    scoreboard players set @s NormalAttackCD 15
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD set value 15

    # 再帰で攻撃
    scoreboard players operation $Distance Temporary = $WaterSpear.normalAttack.range _Database
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/002.spear/normal_attack/loop
    scoreboard players reset $Distance Temporary
    data remove storage riol_api: CustomEffects
    data remove storage riol_api: DamageAPI

    # 必殺中なら追加効果
    execute if entity @s[tag=inSkill.ultimate] if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/002.spear/normal_attack/in_ultimate/_

    # 音を鳴らす
    function riol.assets:core/visual/sound/spear/normal_attack/attack
    
    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target