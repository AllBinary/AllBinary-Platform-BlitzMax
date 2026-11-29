' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses Gauge GameConfiguration

Type GameConfigurationGauge Extends Gauge
    

    Method jinit_GameConfigurationGauge:GameConfigurationGauge(gameConfiguration_l:GameConfiguration)
        Self.jinit_Gauge(gameConfiguration_l.getName(), gameConfiguration_l.isModifiable().booleanValue(), gameConfiguration_l.getMaxValue().intValue() - gameConfiguration_l.getMinValue().intValue(), gameConfiguration_l.getValue().intValue() - gameConfiguration_l.getMinValue().intValue())
        Return Self
    End Method
End Type

Type GameConfigurationGauge_S
    Global jinst:GameConfigurationGauge_S

    Function jc:GameConfigurationGauge_S()
        If jinst = Null Then
            jinst = New GameConfigurationGauge_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

