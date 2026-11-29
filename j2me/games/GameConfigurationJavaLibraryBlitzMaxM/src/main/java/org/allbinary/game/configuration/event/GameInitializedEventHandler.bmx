' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses BasicEventHandler GameInitializedListenerInterface GameInitializedEvent AllBinaryEventObject EventListenerInterface Exception

Type GameInitializedEventHandler Extends BasicEventHandler
    

    Method jinit_GameInitializedEventHandler:GameInitializedEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local gameInitializedListenerInterface_l:GameInitializedListenerInterface = (GameInitializedListenerInterface(eventListenerInterface_l))
        gameInitializedListenerInterface_l.onGameInitialized(GameInitializedEvent(eventObject))
    End Method
End Type

Type GameInitializedEventHandler_S
    Global jinst:GameInitializedEventHandler_S
    Field gameKeyEventHandler:GameInitializedEventHandler

    Function jc:GameInitializedEventHandler_S()
        If jinst = Null Then
            jinst = New GameInitializedEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New GameInitializedEventHandler.jinit_GameInitializedEventHandler()
    End Method
    

    Function getInstance:GameInitializedEventHandler()
        Return GameInitializedEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

