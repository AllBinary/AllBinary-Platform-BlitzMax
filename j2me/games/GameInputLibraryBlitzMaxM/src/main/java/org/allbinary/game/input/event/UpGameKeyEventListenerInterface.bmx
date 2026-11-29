' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses EventListenerInterface GameKeyEvent Exception

Interface UpGameKeyEventListenerInterface Extends EventListenerInterface
    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
End Interface

Type UpGameKeyEventListenerInterface_S
    Global jinst:UpGameKeyEventListenerInterface_S

    Function jc:UpGameKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New UpGameKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

