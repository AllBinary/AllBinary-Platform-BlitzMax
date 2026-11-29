' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollMapGameInputProcessor ScrollMapPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type ScrollMapDownGameInputProcessor Extends ScrollMapGameInputProcessor
    

    Method jinit_ScrollMapDownGameInputProcessor:ScrollMapDownGameInputProcessor(scrollMapPlayerGameInput_l:ScrollMapPlayerGameInput)
        Self.jinit_ScrollMapGameInputProcessor(scrollMapPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.scrollMapPlayerGameInput_t.down()
    End Method
End Type

Type ScrollMapDownGameInputProcessor_S
    Global jinst:ScrollMapDownGameInputProcessor_S

    Function jc:ScrollMapDownGameInputProcessor_S()
        If jinst = Null Then
            jinst = New ScrollMapDownGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

