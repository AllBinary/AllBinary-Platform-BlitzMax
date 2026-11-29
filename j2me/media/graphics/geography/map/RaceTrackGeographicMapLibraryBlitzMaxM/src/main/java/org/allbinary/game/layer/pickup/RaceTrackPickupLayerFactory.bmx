' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses AllBinaryLayerFactoryInterface RaceTrackPickupLayer AllBinaryLayer Exception

Type RaceTrackPickupLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface

    Method jinit_RaceTrackPickupLayerFactory:RaceTrackPickupLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New RaceTrackPickupLayer.jinit_RaceTrackPickupLayer()
    End Method
End Type

Type RaceTrackPickupLayerFactory_S
    Global jinst:RaceTrackPickupLayerFactory_S

    Function jc:RaceTrackPickupLayerFactory_S()
        If jinst = Null Then
            jinst = New RaceTrackPickupLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

