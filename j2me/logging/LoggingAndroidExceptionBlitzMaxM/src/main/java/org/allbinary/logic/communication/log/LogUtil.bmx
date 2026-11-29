' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil Log

Type LogUtil Extends JObject
    Field logFormatUtil_LogUtil_t:LogFormatUtil
    Field LABEL_LogUtil:String
    Field LOG_SUCCESS_LogUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.logFormatUtil_LogUtil_t = LogFormatUtil_S.getInstance()
        Self.LABEL_LogUtil = "org.allbinary"
        Self.LOG_SUCCESS_LogUtil = "org.allbinary: "
    End Method
    

    Method jinit_LogUtil:LogUtil()
        Self.jfields_LogUtil()
        Return Self
    End Method
    

    Method putL(log_l:Log)
        Local specialMessage:String = log_l.getSpecialMessage()
        Local anyType:Object = log_l.getObject()
        Local functionName:String = log_l.getFunctionName()
        Local exception:Object = log_l.getThrowable()
        If log_l <> Null Then
            Self.put(specialMessage, anyType, functionName, exception)
        End If
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = Self.LABEL_LogUtil
        className = JR.className(anyType)
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        android_S.jc().util.Log.i(Self.LABEL_LogUtil, Self.LOG_SUCCESS_LogUtil + message)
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

