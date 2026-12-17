#> riol.cc:core/damage/damage_write/add/attacker
#
#
#
# @within function riol.cc:core/damage/damage_write/_

### ダメージデータをストレージに追加します。

    # ダメージをストレージ値に変換
    data modify storage riol_api: Temporary.Damage set from storage riol_api: DamageAPI.Output.Damage
    
    $execute as @e[scores={OhMyDatID=$(Attacker)},limit=1] run function riol.cc:core/damage/damage_write/add/attacker_owner
    # ダメージ名をストレージ値に変換
    data modify storage riol_api: Temporary.damageName set from storage riol_api: DamageAPI.Argument.DamageName
    # ノックバックの有り無しをストレージ値に記入
    execute if data storage riol_api: DamageAPI.Argument{NoKnockback:0b} run data modify storage riol_api: Temporary.isKnockback set value true

    # 情報が入っているストレージをListに追加
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.Data append from storage riol_api: Temporary

    # 追加ダメージを記入(確定ダメージ以外)
    $execute unless data storage riol_api: DamageAPI.Argument{DamageType:"TrueDamage"} as @e[scores={OhMyDatID=$(Attacker)},limit=1] run function riol.assets:api/add_damage/write
    # ダメージをリストに追加
    function #oh_my_dat:please
    execute if score $addDamage_holder Temporary matches 0.. run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.Data append from storage riol_api: Temporary