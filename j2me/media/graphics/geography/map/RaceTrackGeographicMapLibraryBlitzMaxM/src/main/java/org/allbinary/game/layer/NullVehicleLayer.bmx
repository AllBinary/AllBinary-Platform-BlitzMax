' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses VehicleLayerInterface RuntimeException Group VehicleProperties BasicArrayList BasicDecimal RotationAnimation Exception GeographicMapCellPositionTracking GeographicMapCellHistory Graphics

Type NullVehicleLayer Extends JObject Implements VehicleLayerInterface

    Method jinit_NullVehicleLayer:NullVehicleLayer()
        Return Self
    End Method
    

    Method getName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGroupInterface:Group[]()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setPosition(x:Int, y:Int, z:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHeight:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWidth:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHalfHeight:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHalfWidth:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getXP:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getYP:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getZP:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getX2:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getY2:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getZ2:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isVisible:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method moveDXYZ(dx:Int, dy:Int, dz:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setVisible(visible:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method implmentsTickableInterface:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method implmentsCollidableInterface:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method implmentsGameInputInterface:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method implmentsArtificialIntelligenceCompositeInterface:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getType:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getVehicleProperties:VehicleProperties()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGameKeyEventList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getSpeedBasicDecimal:BasicDecimal()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isReadyForExplosion:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRotationAnimationInterface:RotationAnimation()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setRotationAnimationInterface(animationInterface:RotationAnimation)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isDestroyed:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isFinish:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getFinalPosition:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method handleFinish()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeographicMapCellPositionTracking:GeographicMapCellPositionTracking()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeographicMapCellHistoryArray:GeographicMapCellHistory[]()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setGeographicMapCellHistoryArray(geographicMapCellHistory_l:GeographicMapCellHistory[])
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type NullVehicleLayer_S
    Global jinst:NullVehicleLayer_S
    Field NULL_VEHICLE_LAYER:NullVehicleLayer

    Function jc:NullVehicleLayer_S()
        If jinst = Null Then
            jinst = New NullVehicleLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VEHICLE_LAYER = New NullVehicleLayer.jinit_NullVehicleLayer()
    End Method
End Type

