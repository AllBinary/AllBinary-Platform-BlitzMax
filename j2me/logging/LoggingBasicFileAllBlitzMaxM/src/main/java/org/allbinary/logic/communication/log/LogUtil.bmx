' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Log FileLog Throwable

Type LogUtil Extends JObject
    

    Method jinit_LogUtil:LogUtil()
        Return Self
    End Method
    

    Method putL(log_l:Log)
        Local specialMessage:String = log_l.getSpecialMessage()
        Local anyType:Object = log_l.getObject()
        Local functionName:String = log_l.getFunctionName()
        Local exception:Object = log_l.getThrowable()
        Self.put(specialMessage, anyType, functionName, exception)
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
        FileLog_S.put(specialMessage, anyType, functionName)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
        FileLog_S.put(specialMessage, className, functionName)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        FileLog_S.put(specialMessage, anyType, functionName, Throwable(exception))
    End Method
End Type

Type LogUtil_S
    Global jinst:LogUtil_S
    Field instance:LogUtil

    Function jc:LogUtil_S()
        If jinst = Null Then
            jinst = New LogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogUtil.jinit_LogUtil()
    End Method
    

    Function getInstance:LogUtil()
        Return LogUtil_S.jc().instance
    End Function
End Type

