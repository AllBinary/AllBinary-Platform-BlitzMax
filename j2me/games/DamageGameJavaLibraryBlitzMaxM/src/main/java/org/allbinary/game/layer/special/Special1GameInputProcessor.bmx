' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type Special1GameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_Special1GameInputProcessor:Special1GameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.special1(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special1GameInputProcessor_S
    Global jinst:Special1GameInputProcessor_S

    Function jc:Special1GameInputProcessor_S()
        If jinst = Null Then
            jinst = New Special1GameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

