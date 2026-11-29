' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AndroidInfoFactory AndroidAPI12KeyFactory AndroidAPI9KeyFactory AndroidAPI1KeyFactory AndroidKeyFactory

Type ActivityFractureControllerUtilFactory Extends JObject

    Method jinit_ActivityFractureControllerUtilFactory:ActivityFractureControllerUtilFactory()
        Return Self
    End Method
End Type

Type ActivityFractureControllerUtilFactory_S
    Global jinst:ActivityFractureControllerUtilFactory_S

    Function jc:ActivityFractureControllerUtilFactory_S()
        If jinst = Null Then
            jinst = New ActivityFractureControllerUtilFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:AndroidKeyFactory()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION <= 8 Then
            Return AndroidAPI1KeyFactory_S.getInstance()
        ElseIf SDK_VERSION <= 11 Then
            Return AndroidAPI9KeyFactory_S.getInstance()
        Else
            Return AndroidAPI12KeyFactory_S.getAPI12Instance()
        End If
        Return Null
    End Function
End Type

