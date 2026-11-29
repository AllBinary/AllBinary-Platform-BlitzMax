' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses Processor PlayerGameNotificationHud Exception

Type SetAndRemoveProcessor Extends Processor
    Field updateMeasurementProcessor_SetAndRemoveProcessor:PlayerGameNotificationHud
    

    Method jinit_SetAndRemoveProcessor:SetAndRemoveProcessor(updateMeasurementProcessor:PlayerGameNotificationHud)
        Self.jinit_Processor()
        Self.updateMeasurementProcessor_SetAndRemoveProcessor = updateMeasurementProcessor
        Return Self
    End Method
    

    Method process()
        Self.updateMeasurementProcessor_SetAndRemoveProcessor.setAndRemoveProcess()
    End Method
End Type

Type SetAndRemoveProcessor_S
    Global jinst:SetAndRemoveProcessor_S

    Function jc:SetAndRemoveProcessor_S()
        If jinst = Null Then
            jinst = New SetAndRemoveProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

