' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AndroidInfoFactory GameInputMotionEventProcessorAPI5 GameInputMotionEventProcessorAPI1 BaseGameInputMotionEventProcessor

Type GameInputMotionEventProcessorFactory Extends JObject

    Method jinit_GameInputMotionEventProcessorFactory:GameInputMotionEventProcessorFactory()
        Return Self
    End Method
End Type

Type GameInputMotionEventProcessorFactory_S
    Global jinst:GameInputMotionEventProcessorFactory_S

    Function jc:GameInputMotionEventProcessorFactory_S()
        If jinst = Null Then
            jinst = New GameInputMotionEventProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:BaseGameInputMotionEventProcessor()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION <= 4 Then
            Return GameInputMotionEventProcessorAPI1_S.getInstance()
        Else
            Return GameInputMotionEventProcessorAPI5_S.getInstance()
        End If
        Return Null
    End Function
End Type

