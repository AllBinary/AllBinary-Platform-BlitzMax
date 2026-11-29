' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.api5
' juses GameInputMotionInfo JInteger

Type GameInputMotionInfoAPI5 Extends GameInputMotionInfo
    

    Method jinit_GameInputMotionInfoAPI5:GameInputMotionInfoAPI5()
        Self.jinit_GameInputMotionInfo(JInteger_S.jc().MAX_VALUE, 10)
        Return Self
    End Method
End Type

Type GameInputMotionInfoAPI5_S
    Global jinst:GameInputMotionInfoAPI5_S
    Field instance:GameInputMotionInfoAPI5

    Function jc:GameInputMotionInfoAPI5_S()
        If jinst = Null Then
            jinst = New GameInputMotionInfoAPI5_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInputMotionInfoAPI5.jinit_GameInputMotionInfoAPI5()
    End Method
    

    Function getInstance:GameInputMotionInfoAPI5()
        Return GameInputMotionInfoAPI5_S.jc().instance
    End Function
End Type

