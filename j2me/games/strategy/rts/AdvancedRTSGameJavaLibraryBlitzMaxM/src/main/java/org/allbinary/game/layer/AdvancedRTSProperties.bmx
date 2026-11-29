' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses NoShakeAnimationListener AllBinaryNoVibration WaypointBehaviorBase ShakeAnimationListenerFactory AllBinaryVibration GameConfigurationCentral ShakeAnimationListener AllBinaryVibrationME TickableInterface

Type AdvancedRTSProperties Extends JObject
    Field shakeListener:ShakeAnimationListener
    Field vibration:AllBinaryVibrationME
    Field duration:Int
    Field waypointBehaviorBase:TickableInterface
    

    Method jinit_AdvancedRTSProperties:AdvancedRTSProperties(shakeListener:ShakeAnimationListener, vibration:AllBinaryVibrationME, duration:Int, waypointBehaviorBase_l:TickableInterface)
        Self.shakeListener = shakeListener
        Self.vibration = vibration
        Self.duration = duration
        Self.waypointBehaviorBase = waypointBehaviorBase_l
        Return Self
    End Method
End Type

Type AdvancedRTSProperties_S
    Global jinst:AdvancedRTSProperties_S

    Function jc:AdvancedRTSProperties_S()
        If jinst = Null Then
            jinst = New AdvancedRTSProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createPropertiesSimulated:AdvancedRTSProperties()
        Return New AdvancedRTSProperties.jinit_AdvancedRTSProperties(NoShakeAnimationListener_S.jc().NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration_S.jc().NO_VIBRATION, 0, New WaypointBehaviorBase.jinit_WaypointBehaviorBase())
    End Function
    

    Function createProperties:AdvancedRTSProperties()
        Return New AdvancedRTSProperties.jinit_AdvancedRTSProperties(ShakeAnimationListenerFactory_S.getInstance(), AllBinaryVibration_S.getInstance(), GameConfigurationCentral_S.getInstance().VIBRATION.getValue().intValue() * 100, New WaypointBehaviorBase.jinit_WaypointBehaviorBase())
    End Function
End Type

