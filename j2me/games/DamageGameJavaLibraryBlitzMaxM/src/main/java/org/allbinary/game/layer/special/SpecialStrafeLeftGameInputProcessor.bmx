' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialStrafeLeftGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialStrafeLeftGameInputProcessor:SpecialStrafeLeftGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.strafeLeft()
    End Method
End Type

Type SpecialStrafeLeftGameInputProcessor_S
    Global jinst:SpecialStrafeLeftGameInputProcessor_S

    Function jc:SpecialStrafeLeftGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialStrafeLeftGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

