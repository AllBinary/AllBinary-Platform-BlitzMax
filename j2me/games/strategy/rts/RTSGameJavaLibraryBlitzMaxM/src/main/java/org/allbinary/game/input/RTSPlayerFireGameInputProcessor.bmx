' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses RTSPlayerGameInputProcessor RTSPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type RTSPlayerFireGameInputProcessor Extends RTSPlayerGameInputProcessor
    

    Method jinit_RTSPlayerFireGameInputProcessor:RTSPlayerFireGameInputProcessor(rtsPlayerGameInput_l:RTSPlayerGameInput)
        Self.jinit_RTSPlayerGameInputProcessor(rtsPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.rtsPlayerGameInput_t.addForRemoval(gameKeyEvent_l)
    End Method
End Type

Type RTSPlayerFireGameInputProcessor_S
    Global jinst:RTSPlayerFireGameInputProcessor_S

    Function jc:RTSPlayerFireGameInputProcessor_S()
        If jinst = Null Then
            jinst = New RTSPlayerFireGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

