' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses SimpleWeaponLayer WeaponProperties TimeDelayHelper RemoteInfo Movement Animation Rectangle ViewPositionBase Exception GameTickTimeDelayHelperFactory AllBinaryLayerManager

Type TempExplosionWeaponLayer Extends SimpleWeaponLayer
    Field weaponProperties_t:WeaponProperties
    Field timeDelayHelper_TempExplosionWeaponLayer_t:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TempExplosionWeaponLayer()
        Self.weaponProperties_t = New WeaponProperties.jinit_WeaponProperties(-1:Long, -1:Long, 0, 1000, JR.toShort(Int(0)))
        Self.timeDelayHelper_TempExplosionWeaponLayer_t = New TimeDelayHelper.jinit_TimeDelayHelper(0)
    End Method
    

    Method jinit_TempExplosionWeaponLayer:TempExplosionWeaponLayer(name:String, movement_l:Movement, animationInterface:Animation, rectangle_l:Rectangle, viewPosition:ViewPositionBase, timeDelay:Int)
        Self.jinit_SimpleWeaponLayer(name, RemoteInfo_S.jc().REMOTE_INFO, -1, movement_l, animationInterface, SimpleWeaponLayer_S.createDestroyed(), rectangle_l, viewPosition)
        Self.jfields_TempExplosionWeaponLayer()
        Self.timeDelayHelper_TempExplosionWeaponLayer_t.delay = timeDelay
        Return Self
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.timeDelayHelper_TempExplosionWeaponLayer_t.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Self.getCollidableInferface().collide(Self, Self)
            Self.totalDamage = Self.getInitDamage() + 1
        End If
        Super.processTick(allBinaryLayerManager_l)
    End Method
End Type

Type TempExplosionWeaponLayer_S
    Global jinst:TempExplosionWeaponLayer_S

    Function jc:TempExplosionWeaponLayer_S()
        If jinst = Null Then
            jinst = New TempExplosionWeaponLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

