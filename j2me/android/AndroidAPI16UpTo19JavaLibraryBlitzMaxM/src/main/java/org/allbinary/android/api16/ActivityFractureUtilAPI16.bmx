' Generated Code Do Not Modify
' package org.allbinary.android.api16
' juses ActivityFractureUtilAPI5 View Activity

Type ActivityFractureUtilAPI16 Extends ActivityFractureUtilAPI5

    Method jinit_ActivityFractureUtilAPI16:ActivityFractureUtilAPI16()
        Self.jinit_ActivityFractureUtilAPI5()
        Return Self
    End Method
    

    Method setFullScreen(activity_l:Activity)
        Local decorView:View = activity_l.getWindow().getDecorView()
        Local visibility:Int = View_S.jc().SYSTEM_UI_FLAG_HIDE_NAVIGATION | View_S.jc().SYSTEM_UI_FLAG_FULLSCREEN
        decorView.setSystemUiVisibility(visibility)
    End Method
End Type

Type ActivityFractureUtilAPI16_S
    Global jinst:ActivityFractureUtilAPI16_S
    Field instance16:ActivityFractureUtilAPI16

    Function jc:ActivityFractureUtilAPI16_S()
        If jinst = Null Then
            jinst = New ActivityFractureUtilAPI16_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance16 = New ActivityFractureUtilAPI16.jinit_ActivityFractureUtilAPI16()
    End Method
    

    Function getInstance:ActivityFractureUtilAPI16()
        Return ActivityFractureUtilAPI16_S.jc().instance16
    End Function
End Type

