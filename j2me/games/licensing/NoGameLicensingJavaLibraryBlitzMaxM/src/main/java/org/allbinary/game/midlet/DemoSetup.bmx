' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses GameMidlet

Type DemoSetup Extends JObject

    Method jinit_DemoSetup:DemoSetup()
        Return Self
    End Method
    

    Method init(gameMidlet_l:GameMidlet)
    End Method
End Type

Type DemoSetup_S
    Global jinst:DemoSetup_S

    Function jc:DemoSetup_S()
        If jinst = Null Then
            jinst = New DemoSetup_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

