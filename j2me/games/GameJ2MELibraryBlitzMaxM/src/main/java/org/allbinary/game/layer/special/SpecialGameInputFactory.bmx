' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInput

Type SpecialGameInputFactory Extends JObject

    Method jinit_SpecialGameInputFactory:SpecialGameInputFactory()
        Return Self
    End Method
End Type

Type SpecialGameInputFactory_S
    Global jinst:SpecialGameInputFactory_S
    Field NO_SPECIAL_GAME_INPUT:SpecialGameInput

    Function jc:SpecialGameInputFactory_S()
        If jinst = Null Then
            jinst = New SpecialGameInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_SPECIAL_GAME_INPUT = New SpecialGameInput.jinit_SpecialGameInput()
    End Method
End Type

