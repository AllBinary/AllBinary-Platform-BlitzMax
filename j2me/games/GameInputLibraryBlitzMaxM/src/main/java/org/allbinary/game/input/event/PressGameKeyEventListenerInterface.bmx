' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses EventListenerInterface GameKeyEvent Exception

Interface PressGameKeyEventListenerInterface Extends EventListenerInterface
    Method onPressGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
End Interface

Type PressGameKeyEventListenerInterface_S
    Global jinst:PressGameKeyEventListenerInterface_S

    Function jc:PressGameKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New PressGameKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

