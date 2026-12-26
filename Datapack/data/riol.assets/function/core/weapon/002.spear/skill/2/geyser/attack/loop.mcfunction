#> riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/_
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop

    # 0だったら即終了
    function #oh_my_dat:please
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData{Attack:0i} run return 1
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.Attack set compute default integer {type:"minecraft:sub",left:{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.Attack"},right:{type:"minecraft:constant",value:1}}
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.AttackList

    # 自身を攻撃者に設定
    tag @s add riol.cc.attacker

    # 攻撃範囲を設定
    execute at @s positioned ~-1.5 ~ ~-1.5 run tag @e[type=!#riol.cc:non_living,tag=!riol.cc.attacker,tag=!riol.cc.protect,dx=2,dy=5,dz=2] add riol.cc.target
    
    # ターゲットがいたら攻撃や回復を実行
    execute if entity @e[type=!#riol.cc:non_living,tag=riol.cc.target] run function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/attack
    tag @e[type=!#riol.cc:non_living,tag=riol.cc.target] remove riol.cc.target

    # 範囲を狭めて潜水状態の設置者を上昇させる。
    execute at @s positioned ~-1 ~ ~-1 as @a[tag=riol.cc.owner,tag=riol.cc.weapon.spear,tag=inSkill.skill1,dx=1,dy=4,dz=1] run function riol.assets:core/weapon/002.spear/skill/2/geyser/jump

    # リセット
    tag @s[tag=riol.cc.attacker] remove riol.cc.attacker
    tag @a[tag=riol.cc.owner] remove riol.cc.owner

    function #oh_my_dat:please
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.Attack run function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop
