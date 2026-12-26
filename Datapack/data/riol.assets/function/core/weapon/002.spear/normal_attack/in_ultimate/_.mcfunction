#> riol.assets:core/weapon/002.spear/normal_attack/in_ultimate/_
#
# 必殺中通常攻撃の追加効果
#
# @within function riol.assets:core/weapon/002.spear/normal_attack/_

### 実行

    # 体力を回復
    data modify storage riol_api: HealAPI.Argument.Amount set value 2f
    function riol.cc:core/player/health/heal/_
    data remove storage riol_api: HealAPI