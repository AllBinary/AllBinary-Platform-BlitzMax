' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogLeftGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogLeftGameInputProcessor:SpecialAnalogLeftGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, xAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.leftAnalog(xAnalogValue)
    End Method
End Type

Type SpecialAnalogLeftGameInputProcessor_S
    Global jinst:SpecialAnalogLeftGameInputProcessor_S

    Function jc:SpecialAnalogLeftGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogLeftGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

