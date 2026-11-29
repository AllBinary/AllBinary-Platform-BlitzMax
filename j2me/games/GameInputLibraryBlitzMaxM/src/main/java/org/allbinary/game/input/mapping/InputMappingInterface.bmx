' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses GameKey Input Exception

Interface InputMappingInterface
    Method processInputMapping(gameKey_l:GameKey, input_l:Input)
End Interface

Type InputMappingInterface_S
    Global jinst:InputMappingInterface_S

    Function jc:InputMappingInterface_S()
        If jinst = Null Then
            jinst = New InputMappingInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

