#> riol.assets:core/weapon/002.spear/skill/2/geyser/duration
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/tick

    # スコア減算
    scoreboard players remove @s SkillTick 1
    # 0以下になったら削除
    execute if score @s SkillTick matches ..0 run return run function riol.assets:core/weapon/002.spear/skill/2/geyser/delete

    # 攻撃間隔を計算。
    execute store result score $Tmp Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.AttackDuration
    scoreboard players operation $Tmp Temporary += @s AttackSpeed
    execute if score $Tmp Temporary matches 1000.. run return run function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/_
    
    
    # -----[以下攻撃リセット時以外の処理]-------
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.AttackDuration int 1 run scoreboard players get $Tmp Temporary
    scoreboard players reset $Tmp Temporary

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # オーナーを探索し、必殺状態であったら強化する
    function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData
    execute if entity @s[tag=!riol.cc.002_WaterSpear.skill2.summon_entity.ult] if entity @a[tag=riol.cc.owner,tag=inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/2/geyser/ultimate/in
    execute if entity @s[tag=riol.cc.002_WaterSpear.skill2.summon_entity.ult] if entity @a[tag=riol.cc.owner,tag=!inSkill.ultimate] run function riol.assets:core/weapon/002.spear/skill/2/geyser/ultimate/return

    # あれれー、あるじがいない！帰宅しよう！
    execute unless entity @a[tag=riol.cc.owner] run return run function riol.assets:core/weapon/002.spear/skill/2/geyser/delete

    # 攻撃範囲を設定
    execute at @s positioned ~-1.5 ~ ~-1.5 run tag @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,tag=!riol.cc.protect,dx=2,dy=5,dz=2] add riol.cc.target

    # ターゲットがいたら攻撃や回復を実行
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/attack
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target

    # 範囲を狭めて潜水状態の設置者を上昇させる。
    execute at @s positioned ~-1 ~ ~-1 as @a[tag=riol.cc.owner,tag=riol.cc.weapon.spear,tag=inSkill.skill1,dx=1,dy=4,dz=1] at @s run function riol.assets:core/weapon/002.spear/skill/2/geyser/jump

    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @a[tag=riol.cc.owner] remove riol.cc.owner