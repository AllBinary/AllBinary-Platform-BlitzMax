' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses MeteredGameObjectInterface

Interface MagicGameObjectInterface Extends MeteredGameObjectInterface
End Interface

Type MagicGameObjectInterface_S
    Global jinst:MagicGameObjectInterface_S

    Function jc:MagicGameObjectInterface_S()
        If jinst = Null Then
            jinst = New MagicGameObjectInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

