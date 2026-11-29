' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputProcessor CollidableDestroyableDamageableLayer AllBinaryLayerManager GameKeyEvent Exception

Type SpecialAnalogRightTriggerGameInputProcessor Extends SpecialGameInputProcessor
    

    Method jinit_SpecialAnalogRightTriggerGameInputProcessor:SpecialAnalogRightTriggerGameInputProcessor(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        Self.jinit_SpecialGameInputProcessor(collidableDestroyableDamageableLayer_l)
        Return Self
    End Method
    

    Method processAnalog(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, yAnalogValue:Int)
        Self.collidableDestroyableDamageableLayer_t.rightTrigger(allbinaryLayerManager_l, gameKeyEvent_l, yAnalogValue)
    End Method
End Type

Type SpecialAnalogRightTriggerGameInputProcessor_S
    Global jinst:SpecialAnalogRightTriggerGameInputProcessor_S

    Function jc:SpecialAnalogRightTriggerGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SpecialAnalogRightTriggerGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

