' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses BasicEventHandler GameMidletEventListener AllBinaryEventObject EventListenerInterface Exception

Type GameMidletEventHandler Extends BasicEventHandler
    

    Method jinit_GameMidletEventHandler:GameMidletEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local gameMidletEventListener_l:GameMidletEventListener = GameMidletEventListener(eventListenerInterface_l)
        gameMidletEventListener_l.onGameEnd(eventObject)
    End Method
End Type

Type GameMidletEventHandler_S
    Global jinst:GameMidletEventHandler_S
    Field gameKeyEventHandler:GameMidletEventHandler

    Function jc:GameMidletEventHandler_S()
        If jinst = Null Then
            jinst = New GameMidletEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New GameMidletEventHandler.jinit_GameMidletEventHandler()
    End Method
    

    Function getInstance:GameMidletEventHandler()
        Return GameMidletEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

