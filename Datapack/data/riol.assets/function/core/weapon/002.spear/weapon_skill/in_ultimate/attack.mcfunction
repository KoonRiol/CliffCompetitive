#> riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/attack
#
# スキル攻撃
#
# @within function riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/duration

### スキル攻撃を実行

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 必要な引数を設定
    data modify storage riol_api: Calc.A set from storage riol_api: _Database.WaterSpear._baseAttack
    data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float riol.cc:calc/mul_ab
    execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.ExtraDamage_Amount run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.ExtraDamage_Amount set value 0.0f
    data modify storage riol_api: DamageAPI.Argument.Damage set compute default float \
    {type:"minecraft:add",inputs:[\
        {type:"minecraft:storage",storage:"riol_api:",path:"DamageAPI.Argument.Damage"},\
        {type:"minecraft:mul",inputs:[\
            {type:"minecraft:storage",storage:"riol_api:",path:"_Database.WaterSpear._baseAttack"},\
            {type:"minecraft:mul",inputs:[\
                {type:"minecraft:storage",storage:"riol_api:",path:"_Database.WaterSpear.weaponSkill.extra.damage"},\
                {type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.ExtraDamage_Amount"}]}]}]}
    data remove storage riol_api: Calc
    data modify storage riol_api: DamageAPI.Argument.DamageName set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.DamageType set value "WeaponSkill"
    data modify storage riol_api: DamageAPI.Argument.ElementType set value "Water"
    data modify storage riol_api: DamageAPI.Argument.NoKnockback set value 0b
    function riol.cc:core/damage/attacker_buff/_
    # ストレージにアクセスしているうちにCDを設定。
    tag @s add inCooldown.weapon_skill
    scoreboard players set @s WeaponSkillCD 80
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD set value 80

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
    # 水属性状態異常のトリガー付与
    data modify storage riol_api: CustomEffects.Argument.value set value 100f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 100i
    data modify storage riol_api: CustomEffects.Argument.name set value "水属性状態異常"
    data modify storage riol_api: CustomEffects.Argument.type set value "nore"
    data modify storage riol_api: CustomEffects.Argument.id set value "waterDebuff"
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
    # 攻撃
    execute as @e[tag=riol.cc.target] at @s run function riol.cc:core/damage/_
    data remove storage riol_api: DamageAPI

    # 攻撃できていたらhitパッシブを発動
    execute if entity @e[tag=riol.cc.target] run function #oh_my_dat:please
    execute as @e[tag=riol.cc.target] as @a[tag=riol.cc.attacker,tag=!inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/hit_skill
    execute as @e[tag=riol.cc.target] as @a[tag=riol.cc.attacker,tag=inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/hit_skill
    execute as @e[tag=riol.cc.target] as @a[tag=riol.cc.attacker] run function riol.assets:core/weapon/002.spear/skill/passive/add_fluctuation

    # 音を鳴らす
    function riol.assets:core/visual/sound/spear/weapon_skill/attack
    playsound minecraft:block.bubble_column.upwards_inside master @a ~ ~ ~ 0.8 0.8 0

    # 見た目
    execute anchored eyes run function riol.assets:core/visual/view/spear/weapon_skill/attack/1
    
    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @e[tag=riol.cc.attacked] remove riol.cc.attacked
    tag @e[tag=riol.cc.target] remove riol.cc.target