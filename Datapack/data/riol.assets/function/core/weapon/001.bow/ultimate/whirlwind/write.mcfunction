#> riol.assets:core/weapon/001.bow/ultimate/whirlwind/write
#
# 旋風ダメージの書き込み処理
#
# @within function riol.assets:api/add_damage/write


    # ホルダーを設定
    scoreboard players set $addDamage_holder Temporary 0

    # 名前を旋風ダメージに変更
    data modify storage riol_api: Temporary.damageName set value "001.Bow.Ultimate"

    # 二重ノックバックを防ぐ
    execute if data storage riol_api: Temporary.isKnockback run data remove storage riol_api: Temporary.isKnockback
