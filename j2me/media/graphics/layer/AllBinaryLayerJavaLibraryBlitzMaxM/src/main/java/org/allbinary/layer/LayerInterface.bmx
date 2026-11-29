' Generated Code Do Not Modify
' package org.allbinary.layer
' juses NamedInterface PaintableInterface GroupInterfaceCompositeInterface PositionInterface

Interface LayerInterface Extends NamedInterface, PaintableInterface, GroupInterfaceCompositeInterface, PositionInterface
    Method getHeight:Int()
    Method getWidth:Int()
    Method getHalfHeight:Int()
    Method getHalfWidth:Int()
    Method getXP:Int()
    Method getYP:Int()
    Method getZP:Int()
    Method getX2:Int()
    Method getY2:Int()
    Method getZ2:Int()
    Method isVisible:Int()
    Method moveDXYZ(dx:Int, dy:Int, dz:Int)
    Method setVisible(visible:Int)
    Method implmentsTickableInterface:Int()
    Method implmentsCollidableInterface:Int()
    Method implmentsGameInputInterface:Int()
    Method implmentsArtificialIntelligenceCompositeInterface:Int()
    Method getType:Int()
End Interface

Type LayerInterface_S
    Global jinst:LayerInterface_S

    Function jc:LayerInterface_S()
        If jinst = Null Then
            jinst = New LayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

