' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses

Type ImageSwtUtil Extends JObject

    Method jinit_ImageSwtUtil:ImageSwtUtil()
        Return Self
    End Method
End Type

Type ImageSwtUtil_S
    Global jinst:ImageSwtUtil_S
    Field instance:ImageSwtUtil

    Function jc:ImageSwtUtil_S()
        If jinst = Null Then
            jinst = New ImageSwtUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageSwtUtil.jinit_ImageSwtUtil()
    End Method
    

    Function getInstance:ImageSwtUtil()
        Return ImageSwtUtil_S.jc().instance
    End Function
End Type

