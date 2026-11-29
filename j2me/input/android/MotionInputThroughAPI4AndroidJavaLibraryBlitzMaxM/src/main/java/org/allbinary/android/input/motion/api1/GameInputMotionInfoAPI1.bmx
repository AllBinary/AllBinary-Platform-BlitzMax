' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.api1
' juses GameInputMotionInfo

Type GameInputMotionInfoAPI1 Extends GameInputMotionInfo
    

    Method jinit_GameInputMotionInfoAPI1:GameInputMotionInfoAPI1()
        Self.jinit_GameInputMotionInfo(4, 1)
        Return Self
    End Method
End Type

Type GameInputMotionInfoAPI1_S
    Global jinst:GameInputMotionInfoAPI1_S
    Field instance:GameInputMotionInfoAPI1

    Function jc:GameInputMotionInfoAPI1_S()
        If jinst = Null Then
            jinst = New GameInputMotionInfoAPI1_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInputMotionInfoAPI1.jinit_GameInputMotionInfoAPI1()
    End Method
    

    Function getInstance:GameInputMotionInfoAPI1()
        Return GameInputMotionInfoAPI1_S.jc().instance
    End Function
End Type

