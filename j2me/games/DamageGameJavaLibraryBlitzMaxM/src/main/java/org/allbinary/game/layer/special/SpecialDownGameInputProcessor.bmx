' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialDownGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialDownGameInputProcessor:SpecialDownGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.down()
    End Method
End Type

Type SpecialDownGameInputProcessor_S
    Global jinst:SpecialDownGameInputProcessor_S

    Function jc:SpecialDownGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialDownGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

