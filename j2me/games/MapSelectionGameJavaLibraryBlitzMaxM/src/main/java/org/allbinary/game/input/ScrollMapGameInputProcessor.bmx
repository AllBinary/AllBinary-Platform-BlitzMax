' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputProcessor ScrollMapPlayerGameInput

Type ScrollMapGameInputProcessor Extends GameInputProcessor
    Field scrollMapPlayerGameInput_t:ScrollMapPlayerGameInput
    

    Method jinit_ScrollMapGameInputProcessor:ScrollMapGameInputProcessor(scrollMapPlayerGameInput_l:ScrollMapPlayerGameInput)
        Self.jinit_GameInputProcessor()
        Self.scrollMapPlayerGameInput_t = scrollMapPlayerGameInput_l
        Return Self
    End Method
End Type

Type ScrollMapGameInputProcessor_S
    Global jinst:ScrollMapGameInputProcessor_S

    Function jc:ScrollMapGameInputProcessor_S()
        If jinst = Null Then
            jinst = New ScrollMapGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

