' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.weapon.mine
' juses SimpleWeaponLayer RemoteInfo NoMovementFactory FeaturedAnimationInterfaceFactoryInterfaceFactory MineWeaponResources Rectangle PointFactory ViewPositionBase Exception ViewPositionEventHandler AllBinaryLayer SecondaryPlayerQueueFactory DropWeaponSound

Type MineLayer Extends SimpleWeaponLayer
    Field viewPositionEventHandler_MineLayer_t:ViewPositionEventHandler

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MineLayer()
        Self.viewPositionEventHandler_MineLayer_t = ViewPositionEventHandler_S.getInstance()
    End Method
    

    Method jinit_MineLayer:MineLayer(viewPosition:ViewPositionBase)
        Self.jinit_SimpleWeaponLayer(MineLayer_S.jc().NAME, RemoteInfo_S.jc().REMOTE_INFO, -1, NoMovementFactory_S.getInstance().getMovmentInstance(), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(MineWeaponResources_S.getInstance().RESOURCE).getInstance(0), SimpleWeaponLayer_S.createDestroyed(), New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 10, 10), viewPosition)
        Self.jfields_MineLayer()
        Return Self
    End Method
    

    Method initXYZ(x:Int, y:Int, z:Int)
        Self.setPosition(x + 5, y + 5, z)
        Self.viewPositionEventHandler_MineLayer_t.addListener(AllBinaryLayer(Self))
        SecondaryPlayerQueueFactory_S.getInstance().add(DropWeaponSound_S.getInstance())
    End Method
    

    Method damage(damage:Int, damageType:Int)
        Self.totalDamage = Self.getInitDamage() + 1
    End Method
    

    Method getDamage:Int(damageType:Int)
        Super.getDamage(damageType)
        Return Self.getInitDamage()
    End Method
    

    Method setDestroyed(destroyed:Int)
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            Self.viewPositionEventHandler_MineLayer_t.removeListener(Self)
        End If
    End Method
End Type

Type MineLayer_S
    Global jinst:MineLayer_S
    Field NAME:String

    Function jc:MineLayer_S()
        If jinst = Null Then
            jinst = New MineLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "MineLayer"
    End Method
End Type

