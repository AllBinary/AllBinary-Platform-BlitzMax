' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogRightGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogRightGameInputProcessor:SpecialAnalogRightGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, xAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.rightAnalog(xAnalogValue)
    End Method
End Type

Type SpecialAnalogRightGameInputProcessor_S
    Global jinst:SpecialAnalogRightGameInputProcessor_S

    Function jc:SpecialAnalogRightGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogRightGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

