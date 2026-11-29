' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialStrafeRightGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialStrafeRightGameInputProcessor:SpecialStrafeRightGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.collidableDestroyableDamageableLayer_t.strafeRight()
    End Method
End Type

Type SpecialStrafeRightGameInputProcessor_S
    Global jinst:SpecialStrafeRightGameInputProcessor_S

    Function jc:SpecialStrafeRightGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialStrafeRightGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

