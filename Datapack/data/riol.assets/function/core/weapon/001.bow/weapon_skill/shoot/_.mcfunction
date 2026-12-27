#> riol.assets:core/weapon/001.bow/weapon_skill/shoot/_
#
#   武器スキルの発射処理
#
# @within function riol.assets:core/weapon/001.bow/weapon_skill/_

### 実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 基礎ダメージ
        # 必要な引数を設定
        data modify storage riol_api: Calc.A set from storage riol_api: _Database.WindBow._baseAttack
        data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.weaponSkill.damage
        data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
        data remove storage riol_api: Calc
        data modify storage riol_api: DamageAPI.Argument.DamageName set value "WeaponSkill"
        data modify storage riol_api: DamageAPI.Argument.DamageType set value "WeaponSkill"
        data modify storage riol_api: DamageAPI.Argument.ElementType set value "Wind"
        data modify storage riol_api: DamageAPI.Argument.ExactLocation set value 1b
        function riol.cc:core/damage/attacker_buff/_


    # 追加ダメージの事前準備
        # 必要な引数を設定
        data modify storage riol_api: WindBow_ExDamage.DamageAPI set from storage riol_api: DamageAPI
        data modify storage riol_api: Calc.A set from storage riol_api: _Database.WindBow._baseAttack
        data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.weaponSkill.excharge.damage
        data modify storage riol_api: WindBow_ExDamage.DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
        data remove storage riol_api: Calc
        data modify storage riol_api: WindBow_ExDamage.DamageAPI.Argument.ExactLocation set value 0b
        data modify storage riol_api: WindBow_ExDamage.DamageAPI.Argument.NoKnockback set value 1b

        data modify storage riol_api: CustomEffects.Argument.value set value 50.0f
        data modify storage riol_api: CustomEffects.Argument.duration._ set value 100i
        data modify storage riol_api: CustomEffects.Argument.name set value "脆弱"
        data modify storage riol_api: CustomEffects.Argument.type set value "mul"
        data modify storage riol_api: CustomEffects.Argument.id set value "receivedDamage"
        execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
        data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
        data modify storage riol_api: CustomEffects.Argument.isOwner set value 1b
        data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
        data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    execute unless score @s SkillTick matches 21.. run scoreboard players set $extraCharge Temporary 0
    execute if score @s SkillTick matches 21.. run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge/_

    # CDをセット
    tag @s add inCooldown.weapon_skill
    scoreboard players set @s WeaponSkillCD 30
    scoreboard players set $Tmp Temporary 10
    scoreboard players operation $Tmp Temporary *= $extraCharge Temporary
    scoreboard players operation @s WeaponSkillCD += $Tmp Temporary
    scoreboard players reset $Tmp Temporary
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD int 1 run scoreboard players get @s WeaponSkillCD
    item modify entity @s weapon.mainhand riol.assets:is_cooldown

    # 攻撃を実行
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/loop
    scoreboard players reset $Distance Temporary

    # 基礎の音
    function riol.assets:core/visual/sound/bow/weapon_skill/shoot

    # リセット
    data remove storage riol_api: CustomEffects
    data remove storage riol_api: WindBow_ExDamage
    data remove storage riol_api: DamageAPI
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
    function riol.assets:core/weapon/001.bow/animation/weapon_skill/return/mainhand
    scoreboard players reset @s SkillTick
    scoreboard players reset @s WeaponSkillDuration
    scoreboard players reset $extraCharge Temporary
    tag @s remove inSkill.weapon_skill
    tag @s remove riol.cc.trigger.press_right_click
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target
