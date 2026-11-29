' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses HitPointGameObjectInterface MagicGameObjectInterface

Interface MagicCharacterGameObjectInterface
    Method getHitPointGameObjectInterface:HitPointGameObjectInterface()
    Method getMagicGameObjectInterface:MagicGameObjectInterface()
End Interface

Type MagicCharacterGameObjectInterface_S
    Global jinst:MagicCharacterGameObjectInterface_S

    Function jc:MagicCharacterGameObjectInterface_S()
        If jinst = Null Then
            jinst = New MagicCharacterGameObjectInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

