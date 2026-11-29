' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerInterface VehiclePropertiesCompositeInterface BasicArrayList BasicDecimal RotationAnimation Exception GeographicMapCellPositionTracking GeographicMapCellHistory

Interface VehicleLayerInterface Extends LayerInterface, VehiclePropertiesCompositeInterface
    Method getGameKeyEventList:BasicArrayList()
    Method getSpeedBasicDecimal:BasicDecimal()
    Method isReadyForExplosion:Int()
    Method getRotationAnimationInterface:RotationAnimation()
    Method setRotationAnimationInterface(animationInterface:RotationAnimation)
    Method isDestroyed:Int()
    Method isFinish:Int()
    Method getFinalPosition:Int()
    Method handleFinish()
    Method getGeographicMapCellPositionTracking:GeographicMapCellPositionTracking()
    Method getGeographicMapCellHistoryArray:GeographicMapCellHistory[]()
    Method setGeographicMapCellHistoryArray(geographicMapCellHistory_l:GeographicMapCellHistory[])
End Interface

Type VehicleLayerInterface_S
    Global jinst:VehicleLayerInterface_S

    Function jc:VehicleLayerInterface_S()
        If jinst = Null Then
            jinst = New VehicleLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

