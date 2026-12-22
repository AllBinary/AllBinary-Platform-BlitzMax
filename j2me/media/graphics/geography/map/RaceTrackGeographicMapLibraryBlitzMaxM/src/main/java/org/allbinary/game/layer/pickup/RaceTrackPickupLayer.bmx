' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickupLayer RemoteInfo CountedPickedUpLayerInterfaceFactory NullAnimationFactory Rectangle PointFactory TileLayerPositionIntoViewPosition Exception ViewPositionEventHandler AllBinaryLayer AllBinaryTiledLayer

Type RaceTrackPickupLayer Extends PickupLayer
    Field viewPositionEventHandler_RaceTrackPickupLayer_t:ViewPositionEventHandler

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackPickupLayer()
        Self.viewPositionEventHandler_RaceTrackPickupLayer_t = ViewPositionEventHandler_S.getInstance()
    End Method
    

    Method jinit_RaceTrackPickupLayer:RaceTrackPickupLayer()
        Self.jinit_PickupLayer(RaceTrackPickupLayer_S.jc().NAME, RemoteInfo_S.jc().REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory_S.getFactoryInstance().getInstance(0), New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), New TileLayerPositionIntoViewPosition.jinit_TileLayerPositionIntoViewPosition())
        Self.jfields_RaceTrackPickupLayer()
        Return Self
    End Method
    

    Method setTiledLayer(tiledLayer:AllBinaryTiledLayer)
        Local viewPosition:TileLayerPositionIntoViewPosition = TileLayerPositionIntoViewPosition(Self.getViewPosition())
        viewPosition.setTiledLayer(tiledLayer)
        Self.viewPositionEventHandler_RaceTrackPickupLayer_t.addListener(jcast_RaceTrackPickupLayer_allbinarylayer(Self))
    End Method
    

    Method setDestroyed(destroyed:Int)
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            Self.viewPositionEventHandler_RaceTrackPickupLayer_t.removeListener(Self)
        End If
    End Method
End Type

Type RaceTrackPickupLayer_S
    Global jinst:RaceTrackPickupLayer_S
    Field NAME:String

    Function jc:RaceTrackPickupLayer_S()
        If jinst = Null Then
            jinst = New RaceTrackPickupLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "RaceTrackPickupLayer"
    End Method
End Type

Function jcast_RaceTrackPickupLayer_allbinarylayer:AllBinaryLayer(o:Object)
    Return AllBinaryLayer(o)
End Function

