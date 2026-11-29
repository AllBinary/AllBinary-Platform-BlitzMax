' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses Processor PlayerGameNotificationHud Exception

Type NextUnremoveableProcessor Extends Processor
    Field updateMeasurementProcessor_NextUnremoveableProcessor:PlayerGameNotificationHud
    

    Method jinit_NextUnremoveableProcessor:NextUnremoveableProcessor(updateMeasurementProcessor:PlayerGameNotificationHud)
        Self.jinit_Processor()
        Self.updateMeasurementProcessor_NextUnremoveableProcessor = updateMeasurementProcessor
        Return Self
    End Method
    

    Method process()
        Self.updateMeasurementProcessor_NextUnremoveableProcessor.setNextUnremoveableProcess()
    End Method
End Type

Type NextUnremoveableProcessor_S
    Global jinst:NextUnremoveableProcessor_S

    Function jc:NextUnremoveableProcessor_S()
        If jinst = Null Then
            jinst = New NextUnremoveableProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

