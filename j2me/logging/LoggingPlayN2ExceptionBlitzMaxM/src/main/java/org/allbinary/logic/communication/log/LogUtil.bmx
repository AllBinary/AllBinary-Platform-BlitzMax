' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil Log PreLogUtil CommonStrings PlayN Throwable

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
        If log_l = Null Then
            Return
        End If
        Local specialMessage:String = log_l.getSpecialMessage()
        Local anyType:Object = log_l.getObject()
        Local functionName:String = log_l.getFunctionName()
        Local exception:Object = log_l.getThrowable()
        Self.put(specialMessage, anyType, functionName, exception)
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
        Local className:String = PreLogUtil_S.getClassName(anyType)
        If className = Null Then
            className = CommonStrings_S.getInstance().EMPTY
        End If
        Local message:String = Self.logFormatUtil_LogUtil_t.getS(className, functionName, specialMessage)
        Local playN_l:PlayN = PlayN_S.getInstance()
        playN_l.log().debug(Self.LOG_SUCCESS_LogUtil + message)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
        Local message:String = Self.logFormatUtil_LogUtil_t.getS(className, functionName, specialMessage)
        Local playN_l:PlayN = PlayN_S.getInstance()
        playN_l.log().debug(Self.LOG_SUCCESS_LogUtil + message)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = PreLogUtil_S.getClassName(anyType)
        If className = Null Then
            className = CommonStrings_S.getInstance().EMPTY
        End If
        Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception)
        Local playN_l:PlayN = PlayN_S.getInstance()
        If exception <> Null Then
            playN_l.log().error(Self.LOG_SUCCESS_LogUtil + message, Throwable(exception))
        Else
            playN_l.log().debug(Self.LOG_SUCCESS_LogUtil + message)
        End If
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

