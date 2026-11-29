' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses GameInputProcessor SpecialGameInputInterface

Type SpecialGameInputInterfaceProcessor Extends GameInputProcessor
    Field specialGameInputInterface_t:SpecialGameInputInterface
    

    Method jinit_SpecialGameInputInterfaceProcessor:SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_GameInputProcessor()
        Self.specialGameInputInterface_t = collidableDestroyableDamageableLayer
        Return Self
    End Method
End Type

Type SpecialGameInputInterfaceProcessor_S
    Global jinst:SpecialGameInputInterfaceProcessor_S

    Function jc:SpecialGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

