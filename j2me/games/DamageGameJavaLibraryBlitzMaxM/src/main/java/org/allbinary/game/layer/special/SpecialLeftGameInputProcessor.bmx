' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialLeftGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialLeftGameInputProcessor:SpecialLeftGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.left()
    End Method
End Type

Type SpecialLeftGameInputProcessor_S
    Global jinst:SpecialLeftGameInputProcessor_S

    Function jc:SpecialLeftGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialLeftGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

