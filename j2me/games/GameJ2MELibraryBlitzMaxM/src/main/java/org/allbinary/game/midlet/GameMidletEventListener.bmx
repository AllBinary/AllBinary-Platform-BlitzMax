' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses EventListenerInterface AllBinaryEventObject

Interface GameMidletEventListener Extends EventListenerInterface
    Method onGameEnd(eventObject:AllBinaryEventObject)
End Interface

Type GameMidletEventListener_S
    Global jinst:GameMidletEventListener_S

    Function jc:GameMidletEventListener_S()
        If jinst = Null Then
            jinst = New GameMidletEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

