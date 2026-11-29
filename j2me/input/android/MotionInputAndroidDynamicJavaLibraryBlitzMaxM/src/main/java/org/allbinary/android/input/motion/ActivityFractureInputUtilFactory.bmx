' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AndroidInfoFactory ActivityFractureUtilAPI19 ActivityFractureUtilAPI16 ActivityFractureUtilAPI5 ActivityFractureUtilAPI1 ActivityFractureUtil

Type ActivityFractureInputUtilFactory Extends JObject

    Method jinit_ActivityFractureInputUtilFactory:ActivityFractureInputUtilFactory()
        Return Self
    End Method
End Type

Type ActivityFractureInputUtilFactory_S
    Global jinst:ActivityFractureInputUtilFactory_S

    Function jc:ActivityFractureInputUtilFactory_S()
        If jinst = Null Then
            jinst = New ActivityFractureInputUtilFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ActivityFractureUtil()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION <= 4 Then
            Return ActivityFractureUtilAPI1_S.getInstance()
        ElseIf SDK_VERSION <= 15 Then
            Return ActivityFractureUtilAPI5_S.getInstance()
        ElseIf SDK_VERSION <= 16 Then
            Return ActivityFractureUtilAPI16_S.getInstance()
        Else
            Return ActivityFractureUtilAPI19_S.getInstance()
        End If
        Return Null
    End Function
End Type

