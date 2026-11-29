' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses BasicEventHandler GameFeatureListenerInterface GameFeatureEvent AllBinaryEventObject EventListenerInterface Exception

Type GameFeatureEventHandler Extends BasicEventHandler
    

    Method jinit_GameFeatureEventHandler:GameFeatureEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local gameFeatureListenerInterface_l:GameFeatureListenerInterface = (GameFeatureListenerInterface(eventListenerInterface_l))
        gameFeatureListenerInterface_l.onGameFeatureChange(GameFeatureEvent(eventObject))
    End Method
End Type

Type GameFeatureEventHandler_S
    Global jinst:GameFeatureEventHandler_S
    Field gameKeyEventHandler:GameFeatureEventHandler

    Function jc:GameFeatureEventHandler_S()
        If jinst = Null Then
            jinst = New GameFeatureEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New GameFeatureEventHandler.jinit_GameFeatureEventHandler()
    End Method
    

    Function getInstance:GameFeatureEventHandler()
        Return GameFeatureEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

