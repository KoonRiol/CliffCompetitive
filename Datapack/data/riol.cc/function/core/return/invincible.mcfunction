#> riol.cc:core/return/invincible
#
# 無敵のreturn処理
#
# 

### 実行
    # 無敵を解除
    execute as @e[tag=riol.cc.invincible] run effect clear @s resistance
    execute as @e[tag=riol.cc.invincible] run tag @s remove riol.cc.invincible