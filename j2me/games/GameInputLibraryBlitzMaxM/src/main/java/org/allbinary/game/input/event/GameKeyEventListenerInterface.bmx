' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses DownGameKeyEventListenerInterface UpGameKeyEventListenerInterface PressGameKeyEventListenerInterface

Interface GameKeyEventListenerInterface Extends DownGameKeyEventListenerInterface, UpGameKeyEventListenerInterface, PressGameKeyEventListenerInterface
End Interface

Type GameKeyEventListenerInterface_S
    Global jinst:GameKeyEventListenerInterface_S

    Function jc:GameKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New GameKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

