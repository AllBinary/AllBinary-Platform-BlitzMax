' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputInterface PlayerGameInput

Interface PlayerGameInputCompositeInterface Extends GameInputInterface
    Method getPlayerGameInput:PlayerGameInput()
End Interface

Type PlayerGameInputCompositeInterface_S
    Global jinst:PlayerGameInputCompositeInterface_S

    Function jc:PlayerGameInputCompositeInterface_S()
        If jinst = Null Then
            jinst = New PlayerGameInputCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

