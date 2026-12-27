#> riol.assets:core/weapon/002.spear/weapon_skill/_
#
# 武器スキル
#
# @within function riol.assets:trigger/right_click/_

### 武器スキルを実行

    # 事前に追加使用を防止
    item modify entity @s weapon.mainhand riol.assets:is_cooldown
    tag @s remove riol.cc.trigger.right_click
    # 事前に武器のデータを変更
    data modify storage riol_api: Tmp.PlayerName set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].PlayerName
    function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/player_head with storage riol_api: Tmp
    data remove storage riol_api: Tmp
    # 必殺中なら効果を変える
    execute if entity @s[tag=inSkill.ultimate] run return run function riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/_

### 武器スキルを実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WaterSpear._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.weaponSkill.damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 0b
    function riol.cc:core/damage/attacker_buff/_
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.weapon_skill
    scoreboard players set @s WeaponSkillCD 40
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD set value 40
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation set value 9i

    # 範囲で攻撃
    execute anchored eyes positioned ^ ^ ^2 run tag @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,distance=..4,tag=!riol.cc.protect] add riol.cc.target
    # 低重力のトリガー付与
    data modify storage riol_api: CustomEffects.Argument.value set value 100f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 10i
    data modify storage riol_api: CustomEffects.Argument.name set value "低重力のトリガー"
    data modify storage riol_api: CustomEffects.Argument.type set value "nore"
    data modify storage riol_api: CustomEffects.Argument.id set value "spear_lowGravity_trigger"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    execute as @e[tag=riol.cc.target] at @s run function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects
    # 吹き飛ばし
    data modify storage pl_impulse: in.velocity set from storage riol_api: _Database.WaterSpear.weaponSkill.impuls
    data modify storage pl_impulse: in.add set value false
    data modify storage pl_impulse: in.inertia set value false
    execute as @e[tag=riol.cc.target] if predicate riol.cc:stepping_on rotated ~ -90 run function pl_impulse:motion
    data remove storage pl_impulse: in.velocity
    execute as @e[tag=riol.cc.target] at @s run function riol.cc:core/damage/_
    data remove storage riol_api: DamageAPI

    # 攻撃できていたらhitパッシブを発動
    execute if entity @e[tag=riol.cc.target] run function #oh_my_dat:please
    execute as @e[tag=riol.cc.target] as @a[tag=riol.cc.attacker,tag=!inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/hit_skill
    execute as @e[tag=riol.cc.target] as @a[tag=riol.cc.attacker,tag=inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/hit_skill

    # 音を鳴らす
    function riol.assets:core/visual/sound/spear/weapon_skill/attack
    # 見た目
    execute anchored eyes run function riol.assets:core/visual/view/spear/weapon_skill/attack/2
    
    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[tag=riol.cc.target] remove riol.cc.target