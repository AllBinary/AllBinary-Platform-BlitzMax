' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses WeaponLayer FeaturedAnimationInterfaceFactoryInterfaceFactory ExplosionResources NullIndexedAnimationFactory Animation Exception CollidableWeaponBehavior RemoteInfo Movement Rectangle ViewPositionBase

Type SimpleWeaponLayer Extends WeaponLayer
    

    Method jinit_SimpleWeaponLayer:SimpleWeaponLayer(name:String, remoteInfo_l:RemoteInfo, multiPlayerType:Int, movement_l:Movement, animationInterface:Animation, destroyedAnimationInterface:Animation, rectangle_l:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_WeaponLayer(name, remoteInfo_l, multiPlayerType, movement_l, animationInterface, destroyedAnimationInterface, rectangle_l, viewPosition)
        Self.setCollidableInferface(New CollidableWeaponBehavior.jinit_CollidableWeaponBehavior(True))
        Return Self
    End Method
End Type

Type SimpleWeaponLayer_S
    Global jinst:SimpleWeaponLayer_S

    Function jc:SimpleWeaponLayer_S()
        If jinst = Null Then
            jinst = New SimpleWeaponLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createDestroyed:Animation()
        Return FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().getProcedural(ExplosionResources_S.getInstance().THIRD_EXPLOSION_RESOURCE).getInstanceAnimation(NullIndexedAnimationFactory_S.getFactoryInstance().getInstance(0))
    End Function
End Type

