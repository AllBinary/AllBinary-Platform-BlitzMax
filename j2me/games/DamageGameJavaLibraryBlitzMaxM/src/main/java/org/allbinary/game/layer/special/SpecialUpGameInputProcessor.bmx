' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialUpGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialUpGameInputProcessor:SpecialUpGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.up()
    End Method
End Type

Type SpecialUpGameInputProcessor_S
    Global jinst:SpecialUpGameInputProcessor_S

    Function jc:SpecialUpGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialUpGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

