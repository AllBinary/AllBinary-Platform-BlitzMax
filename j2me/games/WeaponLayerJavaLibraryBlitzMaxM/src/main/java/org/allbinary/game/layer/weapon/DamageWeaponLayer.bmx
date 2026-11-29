' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses WeaponLayer CollidableDamageWeaponBehavior RemoteInfo Movement Animation Rectangle ViewPositionBase Exception

Type DamageWeaponLayer Extends WeaponLayer
    

    Method jinit_DamageWeaponLayer:DamageWeaponLayer(name:String, remoteInfo_l:RemoteInfo, movement_l:Movement, animationInterface:Animation, destroyedAnimationInterface:Animation, rectangle_l:Rectangle, viewPosition:ViewPositionBase, username:String, actorSessionId:Int, id:Int, multiPlayerType:Int)
        Self.jinit_WeaponLayer(name, remoteInfo_l, multiPlayerType, movement_l, animationInterface, destroyedAnimationInterface, rectangle_l, viewPosition)
        Self.setCollidableInferface(New CollidableDamageWeaponBehavior.jinit_CollidableDamageWeaponBehavior(True))
        Return Self
    End Method
End Type

Type DamageWeaponLayer_S
    Global jinst:DamageWeaponLayer_S

    Function jc:DamageWeaponLayer_S()
        If jinst = Null Then
            jinst = New DamageWeaponLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

