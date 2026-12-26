#> riol.cc:core/owner_check/check_projectile
#
#
#
# 

### 自身が召喚した発射体を探索

    function #oh_my_dat:please
    $execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData{Owner:$(ID)} run return run tag @s add riol.cc.check_entity
    return fail