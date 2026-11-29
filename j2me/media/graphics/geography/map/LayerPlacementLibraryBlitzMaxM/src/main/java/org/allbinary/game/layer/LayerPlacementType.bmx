' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Type LayerPlacementType Extends JObject
    Field type__LayerPlacementType:Int
    

    Method jinit_LayerPlacementType:LayerPlacementType(type_:Int)
        Self.type__LayerPlacementType = type_
        Return Self
    End Method
    

    Method getType:Int()
        Return Self.type__LayerPlacementType
    End Method
    

    Method setType(type_:Int)
        Self.type__LayerPlacementType = type_
    End Method
End Type

Type LayerPlacementType_S
    Global jinst:LayerPlacementType_S

    Function jc:LayerPlacementType_S()
        If jinst = Null Then
            jinst = New LayerPlacementType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

