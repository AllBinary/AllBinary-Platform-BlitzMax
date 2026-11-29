' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil LogFactory Log CommonStrings JSystem

Type LogUtil Extends JObject
    Field logFormatUtil_LogUtil_t:LogFormatUtil
    Field LOG_SUCCESS_LogUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.logFormatUtil_LogUtil_t = LogFormatUtil_S.getInstance()
        Self.LOG_SUCCESS_LogUtil = "org.allbinary: "
    End Method
    

    Method jinit_LogUtil:LogUtil()
        Self.jfields_LogUtil()
        Return Self
    End Method
    

    Method putL(log_l:Log)
        If log_l = LogFactory_S.jc().LOG_t Then
            Return
        End If
        Local exception:Object = log_l.getThrowable()
        If exception = Null Then
            Return
        End If
        Local specialMessage:String = log_l.getSpecialMessage()
        Local anyType:Object = log_l.getObject()
        Local functionName:String = log_l.getFunctionName()
        Self.put(specialMessage, anyType, functionName, exception)
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = CommonStrings_S.getInstance().EMPTY
        If JR.className(anyType) <> Null Then
            className = JR.newString(JR.className(anyType))
        End If
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        JR.out_print(Self.LOG_SUCCESS_LogUtil)
        JR.out_println(message)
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

