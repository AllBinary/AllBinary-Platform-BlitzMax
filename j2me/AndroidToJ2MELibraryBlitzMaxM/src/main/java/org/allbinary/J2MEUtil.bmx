' Generated Code Do Not Modify
' package org.allbinary
' juses

Type J2MEUtil Extends JObject
    

    Method jinit_J2MEUtil:J2MEUtil()
        Return Self
    End Method
End Type

Type J2MEUtil_S
    Global jinst:J2MEUtil_S

    Function jc:J2MEUtil_S()
        If jinst = Null Then
            jinst = New J2MEUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isJ2ME:Int()
        Return False
    End Function
    

    Function isJ2SE:Int()
        Return False
    End Function
    

    Function isHTML:Int()
        Return False
    End Function
End Type

