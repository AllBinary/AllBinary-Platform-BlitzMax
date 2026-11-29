' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses

Type DemoGameMidletState Extends JObject
    

    Method jinit_DemoGameMidletState:DemoGameMidletState()
        Return Self
    End Method
End Type

Type DemoGameMidletState_S
    Global jinst:DemoGameMidletState_S

    Function jc:DemoGameMidletState_S()
        If jinst = Null Then
            jinst = New DemoGameMidletState_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

