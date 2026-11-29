' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialFireGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialFireGameInputProcessor:SpecialFireGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.fire(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type SpecialFireGameInputProcessor_S
    Global jinst:SpecialFireGameInputProcessor_S

    Function jc:SpecialFireGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialFireGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

