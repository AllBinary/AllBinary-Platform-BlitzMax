' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type Special2GameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_Special2GameInputProcessor:Special2GameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.special2(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special2GameInputProcessor_S
    Global jinst:Special2GameInputProcessor_S

    Function jc:Special2GameInputProcessor_S()
        If jinst = Null Then
            jinst = New Special2GameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

