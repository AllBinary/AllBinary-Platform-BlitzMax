' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses EventListenerInterface GameKeyEvent Exception

Interface DownGameKeyEventListenerInterface Extends EventListenerInterface
    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
End Interface

Type DownGameKeyEventListenerInterface_S
    Global jinst:DownGameKeyEventListenerInterface_S

    Function jc:DownGameKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New DownGameKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

