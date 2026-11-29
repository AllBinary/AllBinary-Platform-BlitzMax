' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollMapGameInputProcessor ScrollMapPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type ScrollMapRightGameInputProcessor Extends ScrollMapGameInputProcessor
    

    Method jinit_ScrollMapRightGameInputProcessor:ScrollMapRightGameInputProcessor(scrollMapPlayerGameInput_l:ScrollMapPlayerGameInput)
        Self.jinit_ScrollMapGameInputProcessor(scrollMapPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.scrollMapPlayerGameInput_t.right()
    End Method
End Type

Type ScrollMapRightGameInputProcessor_S
    Global jinst:ScrollMapRightGameInputProcessor_S

    Function jc:ScrollMapRightGameInputProcessor_S()
        If jinst = Null Then
            jinst = New ScrollMapRightGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

