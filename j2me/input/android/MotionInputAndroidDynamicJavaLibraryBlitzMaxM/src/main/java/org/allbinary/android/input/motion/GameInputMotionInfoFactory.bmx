' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AndroidInfoFactory GameInputMotionInfoAPI5 GameInputMotionInfoAPI1 GameInputMotionInfo

Type GameInputMotionInfoFactory Extends JObject

    Method jinit_GameInputMotionInfoFactory:GameInputMotionInfoFactory()
        Return Self
    End Method
End Type

Type GameInputMotionInfoFactory_S
    Global jinst:GameInputMotionInfoFactory_S

    Function jc:GameInputMotionInfoFactory_S()
        If jinst = Null Then
            jinst = New GameInputMotionInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:GameInputMotionInfo()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION <= 4 Then
            Return GameInputMotionInfoAPI1_S.getInstance()
        Else
            Return GameInputMotionInfoAPI5_S.getInstance()
        End If
        Return Null
    End Function
End Type

