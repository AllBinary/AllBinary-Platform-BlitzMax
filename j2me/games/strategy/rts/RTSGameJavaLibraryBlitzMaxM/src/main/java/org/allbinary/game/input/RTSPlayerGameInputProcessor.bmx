' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputProcessor RTSPlayerGameInput

Type RTSPlayerGameInputProcessor Extends GameInputProcessor
    Field rtsPlayerGameInput_t:RTSPlayerGameInput
    

    Method jinit_RTSPlayerGameInputProcessor:RTSPlayerGameInputProcessor(rtsPlayerGameInput_l:RTSPlayerGameInput)
        Self.jinit_GameInputProcessor()
        Self.rtsPlayerGameInput_t = rtsPlayerGameInput_l
        Return Self
    End Method
End Type

Type RTSPlayerGameInputProcessor_S
    Global jinst:RTSPlayerGameInputProcessor_S

    Function jc:RTSPlayerGameInputProcessor_S()
        If jinst = Null Then
            jinst = New RTSPlayerGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

