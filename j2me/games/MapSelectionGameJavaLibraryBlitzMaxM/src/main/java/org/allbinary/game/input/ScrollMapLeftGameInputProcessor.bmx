' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollMapGameInputProcessor ScrollMapPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type ScrollMapLeftGameInputProcessor Extends ScrollMapGameInputProcessor
    

    Method jinit_ScrollMapLeftGameInputProcessor:ScrollMapLeftGameInputProcessor(scrollMapPlayerGameInput_l:ScrollMapPlayerGameInput)
        Self.jinit_ScrollMapGameInputProcessor(scrollMapPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.scrollMapPlayerGameInput_t.left()
    End Method
End Type

Type ScrollMapLeftGameInputProcessor_S
    Global jinst:ScrollMapLeftGameInputProcessor_S

    Function jc:ScrollMapLeftGameInputProcessor_S()
        If jinst = Null Then
            jinst = New ScrollMapLeftGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

