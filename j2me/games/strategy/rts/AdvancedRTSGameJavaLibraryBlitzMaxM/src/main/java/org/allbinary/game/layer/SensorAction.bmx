' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Type SensorAction Extends JObject
    Field name:String
    

    Method jinit_SensorAction:SensorAction(name:String)
        Self.name = name
        Return Self
    End Method
End Type

Type SensorAction_S
    Global jinst:SensorAction_S

    Function jc:SensorAction_S()
        If jinst = Null Then
            jinst = New SensorAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

