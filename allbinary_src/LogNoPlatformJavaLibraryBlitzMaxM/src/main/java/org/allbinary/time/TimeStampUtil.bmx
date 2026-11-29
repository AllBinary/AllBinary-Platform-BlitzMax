' Generated Code Do Not Modify
' package org.allbinary.time
' juses RuntimeException

Type TimeStampUtil Extends JObject
    

    Method jinit_TimeStampUtil:TimeStampUtil()
        Return Self
    End Method
    

    Method getAsString:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TimeStampUtil_S
    Global jinst:TimeStampUtil_S
    Field instance:TimeStampUtil

    Function jc:TimeStampUtil_S()
        If jinst = Null Then
            jinst = New TimeStampUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TimeStampUtil.jinit_TimeStampUtil()
    End Method
    

    Function getInstance:TimeStampUtil()
        Return TimeStampUtil_S.jc().instance
    End Function
End Type

