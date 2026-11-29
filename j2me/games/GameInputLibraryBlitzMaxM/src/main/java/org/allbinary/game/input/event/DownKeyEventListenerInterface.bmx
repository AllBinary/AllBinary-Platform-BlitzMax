' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses EventListenerInterface GameKeyEvent Exception JInteger

Interface DownKeyEventListenerInterface Extends EventListenerInterface
    Method onDownKeyEvent(keyInteger:GameKeyEvent)
    Method onDownKey(keyInteger:JInteger)
End Interface

Type DownKeyEventListenerInterface_S
    Global jinst:DownKeyEventListenerInterface_S

    Function jc:DownKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New DownKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

