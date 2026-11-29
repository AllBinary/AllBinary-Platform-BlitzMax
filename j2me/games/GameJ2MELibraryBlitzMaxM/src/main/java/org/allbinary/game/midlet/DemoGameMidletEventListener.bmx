' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses EventListenerInterface DemoGameMidletEvent

Interface DemoGameMidletEventListener Extends EventListenerInterface
    Method onDemoStart()
    Method onGameStart()
    Method onDemoGameMidletEvent(demoGameMidletEvent_l:DemoGameMidletEvent)
End Interface

Type DemoGameMidletEventListener_S
    Global jinst:DemoGameMidletEventListener_S

    Function jc:DemoGameMidletEventListener_S()
        If jinst = Null Then
            jinst = New DemoGameMidletEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

