' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogDownGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogDownGameInputProcessor:SpecialAnalogDownGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, yAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.downAnalog(yAnalogValue)
    End Method
End Type

Type SpecialAnalogDownGameInputProcessor_S
    Global jinst:SpecialAnalogDownGameInputProcessor_S

    Function jc:SpecialAnalogDownGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogDownGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

