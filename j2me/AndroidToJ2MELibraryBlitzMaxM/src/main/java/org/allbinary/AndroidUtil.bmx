' Generated Code Do Not Modify
' package org.allbinary
' juses Activity JInteger Build

Type AndroidUtil Extends JObject

    Method jinit_AndroidUtil:AndroidUtil()
        Return Self
    End Method
End Type

Type AndroidUtil_S
    Global jinst:AndroidUtil_S
    Field NULL_ACTIVITY:Activity
    Field version:Int

    Function jc:AndroidUtil_S()
        If jinst = Null Then
            jinst = New AndroidUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ACTIVITY = New Activity.jinit_Activity()
        Self.version = JInteger_S.parseInt(Build_S.jc().VERSION.SDK)
    End Method
    

    Function isMemoryRestrictive:Int()
        If AndroidUtil_S.jc().version < 30 Then
            Return True
        End If
        Return False
    End Function
    

    Function isAndroid:Int()
        Return True
    End Function
End Type

