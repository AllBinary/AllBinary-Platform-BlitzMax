' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogUpGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogUpGameInputProcessor:SpecialAnalogUpGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, yAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.upAnalog(yAnalogValue)
    End Method
End Type

Type SpecialAnalogUpGameInputProcessor_S
    Global jinst:SpecialAnalogUpGameInputProcessor_S

    Function jc:SpecialAnalogUpGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogUpGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

