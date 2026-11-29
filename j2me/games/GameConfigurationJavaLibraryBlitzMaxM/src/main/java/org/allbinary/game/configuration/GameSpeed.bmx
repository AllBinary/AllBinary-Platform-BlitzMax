' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses GameConfigurationCentral GameConfiguration

Type GameSpeed Extends JObject

    Method jinit_GameSpeed:GameSpeed()
        Return Self
    End Method
    

    Method getSpeed:Int()
        Local speedGameConfiguration:GameConfiguration = GameConfigurationCentral_S.getInstance().SPEED
        Return ((speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue()) + 1)
    End Method
    

    Method getDelay:Int()
        Local speedGameConfiguration:GameConfiguration = GameConfigurationCentral_S.getInstance().SPEED
        Return (19 * (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue()))
    End Method
End Type

Type GameSpeed_S
    Global jinst:GameSpeed_S
    Field instance:GameSpeed

    Function jc:GameSpeed_S()
        If jinst = Null Then
            jinst = New GameSpeed_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameSpeed.jinit_GameSpeed()
    End Method
    

    Function getInstance:GameSpeed()
        Return GameSpeed_S.jc().instance
    End Function
End Type

