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
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "NormalAttack"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 0b
    function riol.cc:core/damage/attacker_buff/_
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.normal_attack
    scoreboard players set @s NormalAttackCD 20
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD set value 20

    # 再帰で攻撃
    scoreboard players operation $Distance Temporary = $WaterSpear.normalAttack.range _Database
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/002.spear/normal_attack/loop
    scoreboard players reset $Distance Temporary
    data remove storage riol_api: CustomEffects
    data remove storage riol_api: DamageAPI

    # 音を鳴らす
    function riol.assets:core/visual/sound/bow/normal_attack/shoot
    
    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[tag=riol.cc.target] remove riol.cc.target