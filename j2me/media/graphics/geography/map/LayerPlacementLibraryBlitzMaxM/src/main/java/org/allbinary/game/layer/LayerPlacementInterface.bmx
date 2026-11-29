' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerPlacementType ABHashtable Exception

Interface LayerPlacementInterface
    Method getWidth:Int()
    Method getHeight:Int()
    Method getLayerType:LayerPlacementType()
    Method getInstance:ABHashtable()
End Interface

Type LayerPlacementInterface_S
    Global jinst:LayerPlacementInterface_S

    Function jc:LayerPlacementInterface_S()
        If jinst = Null Then
            jinst = New LayerPlacementInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

