' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses

Type PlayersSingletonFactory Extends JObject

    Method jinit_PlayersSingletonFactory:PlayersSingletonFactory()
        Return Self
    End Method
End Type

Type PlayersSingletonFactory_S
    Global jinst:PlayersSingletonFactory_S
    Field total:Int

    Function jc:PlayersSingletonFactory_S()
        If jinst = Null Then
            jinst = New PlayersSingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

