' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses GameCanvasRunnableInterface Exception

Interface DemoGameMidletJs
    Method createDemoGameCanvasRunnableInterface:GameCanvasRunnableInterface()
End Interface

Type DemoGameMidletJs_S
    Global jinst:DemoGameMidletJs_S

    Function jc:DemoGameMidletJs_S()
        If jinst = Null Then
            jinst = New DemoGameMidletJs_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

