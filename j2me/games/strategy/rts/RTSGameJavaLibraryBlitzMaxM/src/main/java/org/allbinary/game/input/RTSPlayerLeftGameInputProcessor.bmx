' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses RTSPlayerGameInputProcessor RTSPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type RTSPlayerLeftGameInputProcessor Extends RTSPlayerGameInputProcessor
    

    Method jinit_RTSPlayerLeftGameInputProcessor:RTSPlayerLeftGameInputProcessor(rtsPlayerGameInput_l:RTSPlayerGameInput)
        Self.jinit_RTSPlayerGameInputProcessor(rtsPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.rtsPlayerGameInput_t.left()
    End Method
End Type

Type RTSPlayerLeftGameInputProcessor_S
    Global jinst:RTSPlayerLeftGameInputProcessor_S

    Function jc:RTSPlayerLeftGameInputProcessor_S()
        If jinst = Null Then
            jinst = New RTSPlayerLeftGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

