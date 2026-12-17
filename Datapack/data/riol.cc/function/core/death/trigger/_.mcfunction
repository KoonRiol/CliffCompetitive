#> riol.cc:core/death/trigger/_
#
#
#
#

### じっこう！

    # キルしたのがプレイヤーだったらキル判定をつける
    $scoreboard players add @a[scores={OhMyDatID=$(attackerID)},limit=1] KDScore 1
    $tag @a[scores={OhMyDatID=$(attackerID)},limit=1] add riol.cc.killer
    tag @a[tag=riol.cc.killer] add riol.cc.trigger.kill

    # 距離計算
    data modify storage riol_api: Calc.target set from entity @e[tag=riol.cc.killer,limit=1] Pos
    data modify storage riol_api: Calc.pos set from entity @s Pos
    data modify storage riol_api: Calc.Output set compute default float riol.cc:calc/length
    data modify storage riol_api: Calc.Output set string storage riol_api: Calc.Output 0 -1

    # キルログの表示
    tellraw @a[tag=riol.cc.killer] [{text:">> ",color:aqua},{selector:"@s"},"を倒した！(",{type:"nbt",source:"storage",storage:"riol_api:",nbt:Calc.Output,interpret:1b,color:green},{text:"m) +1",color:aqua}]
    tellraw @s[type=player] [{text:">> ",color:red},{selector:"@e[tag=riol.cc.killer]"},"に倒された -1"]

    # ないない
    tag @a remove riol.cc.killer
    data remove storage riol_api: Calc