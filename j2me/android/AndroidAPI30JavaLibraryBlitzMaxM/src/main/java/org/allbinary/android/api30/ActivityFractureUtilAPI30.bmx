' Generated Code Do Not Modify
' package org.allbinary.android.api30
' juses ActivityFractureUtilAPI5 Window WindowCompat WindowInsetsControllerCompat WindowInsetsCompat Activity

Type ActivityFractureUtilAPI30 Extends ActivityFractureUtilAPI5

    Method jinit_ActivityFractureUtilAPI30:ActivityFractureUtilAPI30()
        Self.jinit_ActivityFractureUtilAPI5()
        Return Self
    End Method
    

    Method setFullScreen(activity_l:Activity)
        Local window_l:Window = activity_l.getWindow()
        Local windowInsetsController:WindowInsetsControllerCompat = WindowCompat_S.getInsetsController(window_l, window_l.getDecorView())
        windowInsetsController.hide(WindowInsetsCompat_S.jc().Type_.systemBars())
        windowInsetsController.setSystemBarsBehavior(WindowInsetsControllerCompat_S.jc().BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)
    End Method
End Type

Type ActivityFractureUtilAPI30_S
    Global jinst:ActivityFractureUtilAPI30_S
    Field instance30:ActivityFractureUtilAPI30

    Function jc:ActivityFractureUtilAPI30_S()
        If jinst = Null Then
            jinst = New ActivityFractureUtilAPI30_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance30 = New ActivityFractureUtilAPI30.jinit_ActivityFractureUtilAPI30()
    End Method
    

    Function getInstance:ActivityFractureUtilAPI30()
        Return ActivityFractureUtilAPI30_S.jc().instance30
    End Function
End Type

