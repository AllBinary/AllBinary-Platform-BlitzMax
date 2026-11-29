' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.configuration
' juses MotionGestureConfiguration

Type MotionGestureConfigurationFactory Extends JObject
    

    Method jinit_MotionGestureConfigurationFactory:MotionGestureConfigurationFactory()
        Return Self
    End Method
End Type

Type MotionGestureConfigurationFactory_S
    Global jinst:MotionGestureConfigurationFactory_S
    Field config:MotionGestureConfiguration

    Function jc:MotionGestureConfigurationFactory_S()
        If jinst = Null Then
            jinst = New MotionGestureConfigurationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.config = New MotionGestureConfiguration.jinit_MotionGestureConfiguration()
    End Method
    

    Function getInstance:MotionGestureConfiguration()
        Return MotionGestureConfigurationFactory_S.jc().config
    End Function
End Type

