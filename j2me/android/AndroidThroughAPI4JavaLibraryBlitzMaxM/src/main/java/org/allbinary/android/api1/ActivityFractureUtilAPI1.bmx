' Generated Code Do Not Modify
' package org.allbinary.android.api1
' juses ActivityFractureUtil Activity Exception WindowManager

Type ActivityFractureUtilAPI1 Extends ActivityFractureUtil

    Method jinit_ActivityFractureUtilAPI1:ActivityFractureUtilAPI1()
        Self.jinit_ActivityFractureUtil()
        Return Self
    End Method
    

    Method process(activity_l:Activity)
    End Method
    

    Method setFullScreen(activity_l:Activity)
        activity_l.getWindow().setFlags(WindowManager_S.jc().LayoutParams.FLAG_FULLSCREEN, WindowManager_S.jc().LayoutParams.FLAG_FULLSCREEN)
    End Method
End Type

Type ActivityFractureUtilAPI1_S
    Global jinst:ActivityFractureUtilAPI1_S
    Field instance:ActivityFractureUtilAPI1

    Function jc:ActivityFractureUtilAPI1_S()
        If jinst = Null Then
            jinst = New ActivityFractureUtilAPI1_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ActivityFractureUtilAPI1.jinit_ActivityFractureUtilAPI1()
    End Method
    

    Function getInstance:ActivityFractureUtilAPI1()
        Return ActivityFractureUtilAPI1_S.jc().instance
    End Function
End Type

