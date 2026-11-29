' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogLeftTriggerGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogLeftTriggerGameInputProcessor:SpecialAnalogLeftTriggerGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, yAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.leftTrigger(allbinaryLayerManager_l, gameKeyEvent_l, yAnalogValue)
    End Method
End Type

Type SpecialAnalogLeftTriggerGameInputProcessor_S
    Global jinst:SpecialAnalogLeftTriggerGameInputProcessor_S

    Function jc:SpecialAnalogLeftTriggerGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogLeftTriggerGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

