' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses

Type GameInputMotionInfo Extends JObject
    Field MAX_API:Int
    Field MAX_POINTERS:Int
    

    Method jinit_GameInputMotionInfo:GameInputMotionInfo(maxApi:Int, maxPointers:Int)
        Self.MAX_API = maxApi
        Self.MAX_POINTERS = maxPointers
        Return Self
    End Method
End Type

Type GameInputMotionInfo_S
    Global jinst:GameInputMotionInfo_S

    Function jc:GameInputMotionInfo_S()
        If jinst = Null Then
            jinst = New GameInputMotionInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

