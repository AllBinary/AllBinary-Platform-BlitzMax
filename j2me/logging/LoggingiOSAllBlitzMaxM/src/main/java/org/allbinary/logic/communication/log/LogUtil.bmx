' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil Log CommonStrings StringMaker CommonSeps JInteger TsUtil JSystem

Type LogUtil Extends JObject
    Field logFormatUtil_LogUtil_t:LogFormatUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.logFormatUtil_LogUtil_t = LogFormatUtil_S.getInstance()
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
        Self.put(specialMessage, anyType, functionName, exception)
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
        Local className:String = CommonStrings_S.getInstance().EMPTY
        If JR.className(anyType) <> Null Then
            className = JR.newString(New StringMaker.jinit_StringMaker().append(JR.className(anyType)).append(CommonSeps_S.getInstance().COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(anyType))).toString())
        End If
        Local message:String = Self.logFormatUtil_LogUtil_t.getS(className, functionName, specialMessage)
        JR.out_print(LogUtil_S.jc().LOG_SUCCESS)
        JR.out_println(message)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
        className = JR.newString(New StringMaker.jinit_StringMaker().append(className).append(CommonSeps_S.getInstance().COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(Self.anyType))).toString())
        Local message:String = Self.logFormatUtil_LogUtil_t.getS(className, functionName, specialMessage)
        JR.out_print(LogUtil_S.jc().LOG_SUCCESS)
        JR.out_println(message)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = CommonStrings_S.getInstance().EMPTY
        If JR.className(anyType) <> Null Then
            className = JR.newString(New StringMaker.jinit_StringMaker().append(JR.className(anyType)).append(CommonSeps_S.getInstance().COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(anyType))).toString())
        End If
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        JR.out_print(LogUtil_S.jc().LOG_SUCCESS)
        JR.out_println(message)
    End Method
End Type

Type LogUtil_S
    Global jinst:LogUtil_S
    Field instance:LogUtil
    Field LOG_SUCCESS:String

    Function jc:LogUtil_S()
        If jinst = Null Then
            jinst = New LogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogUtil.jinit_LogUtil()
        Self.LOG_SUCCESS = "org.allbinary: "
    End Method
    

    Function getInstance:LogUtil()
        Return LogUtil_S.jc().instance
    End Function
End Type

