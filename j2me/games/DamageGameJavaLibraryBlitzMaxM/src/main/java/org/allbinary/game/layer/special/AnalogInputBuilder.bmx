' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses Canvas SpecialUpGameInputProcessor SpecialDownGameInputProcessor SpecialRightGameInputProcessor SpecialLeftGameInputProcessor Special1GameInputProcessor Special3GameInputProcessor GameInputProcessor CollidableDestroyableDamageableLayer SpecialAnalogUpGameInputProcessor SpecialAnalogDownGameInputProcessor SpecialAnalogRightGameInputProcessor SpecialAnalogLeftGameInputProcessor SpecialAnalogLeftTriggerGameInputProcessor SpecialAnalogRightTriggerGameInputProcessor

Type AnalogInputBuilder Extends JObject

    Method jinit_AnalogInputBuilder:AnalogInputBuilder()
        Return Self
    End Method
    

    Method disable(inputProcessorArray:GameInputProcessor[], collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        inputProcessorArray[Canvas_S.jc().UP] = New SpecialUpGameInputProcessor.jinit_SpecialUpGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().DOWN] = New SpecialDownGameInputProcessor.jinit_SpecialDownGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().RIGHT] = New SpecialRightGameInputProcessor.jinit_SpecialRightGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().LEFT] = New SpecialLeftGameInputProcessor.jinit_SpecialLeftGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().KEY_NUM0] = New Special1GameInputProcessor.jinit_Special1GameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().KEY_NUM5] = New Special3GameInputProcessor.jinit_Special3GameInputProcessor(collidableDestroyableDamageableLayer_l)
    End Method
    

    Method enable(inputProcessorArray:GameInputProcessor[], collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        inputProcessorArray[Canvas_S.jc().UP] = New SpecialAnalogUpGameInputProcessor.jinit_SpecialAnalogUpGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().DOWN] = New SpecialAnalogDownGameInputProcessor.jinit_SpecialAnalogDownGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().RIGHT] = New SpecialAnalogRightGameInputProcessor.jinit_SpecialAnalogRightGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().LEFT] = New SpecialAnalogLeftGameInputProcessor.jinit_SpecialAnalogLeftGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().KEY_NUM0] = New SpecialAnalogLeftTriggerGameInputProcessor.jinit_SpecialAnalogLeftTriggerGameInputProcessor(collidableDestroyableDamageableLayer_l)
        inputProcessorArray[Canvas_S.jc().KEY_NUM5] = New SpecialAnalogRightTriggerGameInputProcessor.jinit_SpecialAnalogRightTriggerGameInputProcessor(collidableDestroyableDamageableLayer_l)
    End Method
End Type

Type AnalogInputBuilder_S
    Global jinst:AnalogInputBuilder_S
    Field instance:AnalogInputBuilder

    Function jc:AnalogInputBuilder_S()
        If jinst = Null Then
            jinst = New AnalogInputBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnalogInputBuilder.jinit_AnalogInputBuilder()
    End Method
    

    Function getInstance:AnalogInputBuilder()
        Return AnalogInputBuilder_S.jc().instance
    End Function
End Type

