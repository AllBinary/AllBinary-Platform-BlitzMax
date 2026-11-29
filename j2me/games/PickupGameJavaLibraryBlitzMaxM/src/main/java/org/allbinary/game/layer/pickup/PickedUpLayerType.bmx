' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses

Type PickedUpLayerType Extends JObject
    Field name_PickedUpLayerType:String
    

    Method jinit_PickedUpLayerType:PickedUpLayerType(name:String)
        Self.name_PickedUpLayerType = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_PickedUpLayerType
    End Method
End Type

Type PickedUpLayerType_S
    Global jinst:PickedUpLayerType_S

    Function jc:PickedUpLayerType_S()
        If jinst = Null Then
            jinst = New PickedUpLayerType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

