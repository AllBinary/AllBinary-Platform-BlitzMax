' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup
' juses PickupLayer TickableInterface CountedPickedUpLayerInterfaceFactory NullAnimationFactory Rectangle PointFactory ViewPosition RemoteInfo Exception AllBinaryLayerManager

Type FallingPickupLayer Extends PickupLayer Implements TickableInterface
    

    Method jinit_FallingPickupLayer:FallingPickupLayer(remoteInfo_l:RemoteInfo)
        Self.jinit_PickupLayer(FallingPickupLayer_S.jc().NAME, remoteInfo_l, 0, CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory_S.getFactoryInstance().getInstance(0), New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), ViewPosition_S.getInstanceD())
        Return Self
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Self.setPosition(Self.x, Self.y + 1, Self.z)
    End Method
    

    Method implmentsTickableInterface:Int()
        Return True
    End Method
End Type

Type FallingPickupLayer_S
    Global jinst:FallingPickupLayer_S
    Field NAME:String

    Function jc:FallingPickupLayer_S()
        If jinst = Null Then
            jinst = New FallingPickupLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "FallingPickupLayer"
    End Method
End Type

