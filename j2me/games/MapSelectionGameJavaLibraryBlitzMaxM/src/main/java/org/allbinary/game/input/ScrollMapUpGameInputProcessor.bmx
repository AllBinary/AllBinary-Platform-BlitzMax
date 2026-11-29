' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollMapGameInputProcessor ScrollMapPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type ScrollMapUpGameInputProcessor Extends ScrollMapGameInputProcessor
    

    Method jinit_ScrollMapUpGameInputProcessor:ScrollMapUpGameInputProcessor(scrollMapPlayerGameInput_l:ScrollMapPlayerGameInput)
        Self.jinit_ScrollMapGameInputProcessor(scrollMapPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.scrollMapPlayerGameInput_t.up()
    End Method
End Type

Type ScrollMapUpGameInputProcessor_S
    Global jinst:ScrollMapUpGameInputProcessor_S

    Function jc:ScrollMapUpGameInputProcessor_S()
        If jinst = Null Then
            jinst = New ScrollMapUpGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

