' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses RTSPlayerGameInputProcessor RTSPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type RTSPlayerRightGameInputProcessor Extends RTSPlayerGameInputProcessor
    

    Method jinit_RTSPlayerRightGameInputProcessor:RTSPlayerRightGameInputProcessor(rtsPlayerGameInput_l:RTSPlayerGameInput)
        Self.jinit_RTSPlayerGameInputProcessor(rtsPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.rtsPlayerGameInput_t.right()
    End Method
End Type

Type RTSPlayerRightGameInputProcessor_S
    Global jinst:RTSPlayerRightGameInputProcessor_S

    Function jc:RTSPlayerRightGameInputProcessor_S()
        If jinst = Null Then
            jinst = New RTSPlayerRightGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

