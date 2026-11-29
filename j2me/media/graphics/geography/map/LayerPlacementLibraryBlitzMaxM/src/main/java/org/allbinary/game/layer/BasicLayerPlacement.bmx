' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerPlacementType

Type BasicLayerPlacement Extends JObject
    Field layerType_BasicLayerPlacement:LayerPlacementType
    Field width_BasicLayerPlacement:Int
    Field height_BasicLayerPlacement:Int
    

    Method jinit_BasicLayerPlacement:BasicLayerPlacement(layerType:LayerPlacementType, width:Int, height:Int)
        Self.layerType_BasicLayerPlacement = layerType
        Self.width_BasicLayerPlacement = width
        Self.height_BasicLayerPlacement = height
        Return Self
    End Method
    

    Method getWidth:Int()
        Return Self.width_BasicLayerPlacement
    End Method
    

    Method getHeight:Int()
        Return Self.height_BasicLayerPlacement
    End Method
    

    Method getLayerType:LayerPlacementType()
        Return Self.layerType_BasicLayerPlacement
    End Method
    

    Method setLayerType(layerType:LayerPlacementType)
        Self.layerType_BasicLayerPlacement = layerType
    End Method
End Type

Type BasicLayerPlacement_S
    Global jinst:BasicLayerPlacement_S

    Function jc:BasicLayerPlacement_S()
        If jinst = Null Then
            jinst = New BasicLayerPlacement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

