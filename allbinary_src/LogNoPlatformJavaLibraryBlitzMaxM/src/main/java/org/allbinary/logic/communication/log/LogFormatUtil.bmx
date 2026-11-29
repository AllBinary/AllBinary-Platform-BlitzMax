' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses RuntimeException

Type LogFormatUtil Extends JObject
    

    Method jinit_LogFormatUtil:LogFormatUtil()
        Return Self
    End Method
    

    Method get:String(className:String, functionName:String, specialMessage:String, exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getS:String(className:String, functionName:String, specialMessage:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getO:String(exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type LogFormatUtil_S
    Global jinst:LogFormatUtil_S
    Field instance:LogFormatUtil

    Function jc:LogFormatUtil_S()
        If jinst = Null Then
            jinst = New LogFormatUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogFormatUtil.jinit_LogFormatUtil()
    End Method
    

    Function getInstance:LogFormatUtil()
        Return LogFormatUtil_S.jc().instance
    End Function
End Type

