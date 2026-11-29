' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses CommonSeps LogFormatUtil Log NullUtil StringMaker JInteger TsUtil

Type LogUtil Extends JObject
    Field commonSeps_LogUtil_t:CommonSeps
    Field logFormatUtil_LogUtil_t:LogFormatUtil
    Field LABEL_LogUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.commonSeps_LogUtil_t = CommonSeps_S.getInstance()
        Self.logFormatUtil_LogUtil_t = LogFormatUtil_S.getInstance()
        Self.LABEL_LogUtil = "org.allbinary"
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
        Self.put(specialMessage, anyType, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Method
    

    Method putFS(specialMessage:String, string__l:String, functionName:String)
        Self.putS(specialMessage, string__l, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = Self.LABEL_LogUtil
        className = JR.newString(New StringMaker.jinit_StringMaker().append(JR.className(anyType)).append(Self.commonSeps_LogUtil_t.COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(anyType))).toString())
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        android_S.jc().util.Log.i(Self.LABEL_LogUtil, message)
    End Method
    

    Method putS(specialMessage:String, string__l:String, functionName:String, exception:Object)
        Local className:String = Self.LABEL_LogUtil
        className = JR.newString(New StringMaker.jinit_StringMaker().append(string__l).append(Self.commonSeps_LogUtil_t.COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(string__l))).toString())
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        android_S.jc().util.Log.i(Self.LABEL_LogUtil, message)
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

