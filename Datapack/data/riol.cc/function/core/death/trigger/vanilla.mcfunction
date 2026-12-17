#> riol.cc:core/death/trigger/vanilla
#
#
#
#

### じっこう！

    # キルのアシストをしたのがプレイヤーだったらキル判定をつける
    $scoreboard players add @a[scores={OhMyDatID=$(attackerID)},limit=1] KDScore 1
    $tag @a[scores={OhMyDatID=$(attackerID)},limit=1] add riol.cc.killer
    tag @a[tag=riol.cc.killer] add riol.cc.trigger.kill

    # キルログの表示
    tellraw @a[tag=riol.cc.killer] [{text:">> ",color:aqua},{selector:"@s"},"を倒すアシストをした！"]

    # ないない
    tag @a remove riol.cc.killer
    data remove storage riol_api: Calc