' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses GameInputProcessor CollidableDestroyableDamageableLayer

Type SpecialGameInputProcessor Extends GameInputProcessor
    Field collidableDestroyableDamageableLayer_t:CollidableDestroyableDamageableLayer
    

    Method jinit_SpecialGameInputProcessor:SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_GameInputProcessor()
        Self.collidableDestroyableDamageableLayer_t = collidableDestroyableDamageableLayer_l
        Return Self
    End Method
End Type

Type SpecialGameInputProcessor_S
    Global jinst:SpecialGameInputProcessor_S

    Function jc:SpecialGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

