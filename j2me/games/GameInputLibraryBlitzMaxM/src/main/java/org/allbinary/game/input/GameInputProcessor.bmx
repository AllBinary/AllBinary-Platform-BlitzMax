' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AllBinaryLayerManager GameKeyEvent Exception JInteger

Type GameInputProcessor Extends JObject
    

    Method jinit_GameInputProcessor:GameInputProcessor()
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method processReleasedEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, analogValue:Int)
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, keyAsInteger:JInteger)
    End Method
    

    Method processReleased(allbinaryLayerManager_l:AllBinaryLayerManager, keyAsInteger:JInteger)
    End Method
End Type

Type GameInputProcessor_S
    Global jinst:GameInputProcessor_S
    Field instance:GameInputProcessor

    Function jc:GameInputProcessor_S()
        If jinst = Null Then
            jinst = New GameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInputProcessor.jinit_GameInputProcessor()
    End Method
    

    Function getInstance:GameInputProcessor()
        Return GameInputProcessor_S.jc().instance
    End Function
End Type

