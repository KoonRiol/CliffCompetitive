#> riol.cc:core/player/_
#
#

### プレイヤーの毎Tick処理

# IDがないときにストレージを作成
execute as @a[tag=!Player] run function riol.cc:core/player/init/_

# キャッシュを保存
execute as @a[tag=Player] run function riol.cc:core/cache/_

# 落下が終了または落下ダメージの計算が終了したとき、ステータスを元に戻す
execute as @a[tag=riol.cc.fallprotect] if predicate riol.cc:stepping_on run function riol.cc:core/return/fallprotect