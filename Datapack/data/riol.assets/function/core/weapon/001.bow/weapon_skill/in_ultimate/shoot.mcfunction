#> riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/shoot
#
# 強化武器スキル
#
# @within function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/tick

### 通常攻撃を実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WindBow._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.weaponSkill.ultimate_damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Wind"
    data modify storage riol_api: DamageAPI.Argument.ExactLocation set value 1b
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 1b
    function riol.cc:core/damage/attacker_buff/_
    # デバフもね
    data modify storage riol_api: CustomEffects.Argument.value set value 50.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 100i
    data modify storage riol_api: CustomEffects.Argument.name set value "脆弱"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "receivedDamage"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.isOwner set value 1b
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.weapon_skill
    scoreboard players set @s WeaponSkillCD 50
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD set value 50

    # 再帰でデバフ判定と攻撃
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/loop
    scoreboard players reset $Distance Temporary
    data remove storage riol_api: CustomEffects
    data remove storage riol_api: DamageAPI

    # 天賦を発動
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function #oh_my_dat:please
    execute as @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/001.bow/skill/passive/hit

    # 音を鳴らす
    function riol.assets:core/visual/sound/bow/weapon_skill/shoot_ultimate

    # 見た目も
    function riol.assets:core/visual/view/bow/weapon_skill/shoot/5

    # 必殺技のカウントを減算
    execute unless entity @e[tag=riol.cc.target] run function riol.assets:core/weapon/001.bow/ultimate/subtract

    
    # リセット
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
    scoreboard players reset @s SkillTick
    scoreboard players reset @s WeaponSkillDuration
    tag @s remove inSkill.weapon_skill
    tag @s remove riol.cc.trigger.press_right_click
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target