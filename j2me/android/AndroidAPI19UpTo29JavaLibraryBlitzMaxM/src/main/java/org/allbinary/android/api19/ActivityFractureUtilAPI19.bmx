' Generated Code Do Not Modify
' package org.allbinary.android.api19
' juses ActivityFractureUtilAPI5 View Activity

Type ActivityFractureUtilAPI19 Extends ActivityFractureUtilAPI5

    Method jinit_ActivityFractureUtilAPI19:ActivityFractureUtilAPI19()
        Self.jinit_ActivityFractureUtilAPI5()
        Return Self
    End Method
    

    Method setFullScreen(activity_l:Activity)
        Local decorView:View = activity_l.getWindow().getDecorView()
        Local visibility:Int = (View_S.jc().SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View_S.jc().SYSTEM_UI_FLAG_HIDE_NAVIGATION) | View_S.jc().SYSTEM_UI_FLAG_FULLSCREEN
        decorView.setSystemUiVisibility(visibility)
    End Method
End Type

Type ActivityFractureUtilAPI19_S
    Global jinst:ActivityFractureUtilAPI19_S
    Field instance19:ActivityFractureUtilAPI19

    Function jc:ActivityFractureUtilAPI19_S()
        If jinst = Null Then
            jinst = New ActivityFractureUtilAPI19_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance19 = New ActivityFractureUtilAPI19.jinit_ActivityFractureUtilAPI19()
    End Method
    

    Function getInstance:ActivityFractureUtilAPI19()
        Return ActivityFractureUtilAPI19_S.jc().instance19
    End Function
End Type

