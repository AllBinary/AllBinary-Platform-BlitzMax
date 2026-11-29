' Generated Code Do Not Modify
' package org.allbinary
' juses

Type AndroidUtil Extends JObject
    

    Method jinit_AndroidUtil:AndroidUtil()
        Return Self
    End Method
End Type

Type AndroidUtil_S
    Global jinst:AndroidUtil_S

    Function jc:AndroidUtil_S()
        If jinst = Null Then
            jinst = New AndroidUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isMemoryRestrictive:Int()
        Return False
    End Function
    

    Function isAndroid:Int()
        Return False
    End Function
End Type

