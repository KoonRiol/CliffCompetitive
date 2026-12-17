#> riol.cc:core/player/_
#
#

### プレイヤーの毎Tick処理

# IDがないときにストレージを作成
execute as @a[tag=!Player] run function riol.cc:core/player/init/_

# キャッシュを保存
execute as @a[tag=Player] run function riol.cc:core/cache/_

# 落下が終了または落下ダメージの計算が終了したとき、ステータスを元に戻す
execute as @a[tag=riol.cc.fallprotect,predicate=riol.cc:on_ground] run attribute @s minecraft:fall_damage_multiplier modifier remove riol_api:explode_fall_damage
execute as @a[tag=riol.cc.fallprotect,predicate=riol.cc:on_ground] run attribute @s safe_fall_distance modifier remove riol_api:explode_fall_damage_block
execute as @a[tag=riol.cc.fallprotect,predicate=riol.cc:on_ground] run attribute @s gravity modifier remove riol_api:explode_fall_gravity
execute as @a[tag=riol.cc.fallprotect,predicate=riol.cc:on_ground] run tag @s remove riol.cc.fallprotect