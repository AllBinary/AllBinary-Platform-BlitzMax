' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses TimeStampUtil CommonSeps CommonLabels StringMaker StringUtil ExceptionUtil NullUtil Throwable

Type LogFormatUtil Extends JObject
    Field timeStampUtil_LogFormatUtil_t:TimeStampUtil
    Field commonSeps_LogFormatUtil_t:CommonSeps
    Field NONE_LogFormatUtil:String
    Field LOG_ERROR_LogFormatUtil:String
    Field EMPTY_LogFormatUtil:String
    Field STACK_TRACE_LogFormatUtil:String
    Field TIME_LogFormatUtil:String
    Field CLASS_NAME_LogFormatUtil:String
    Field FUNCTION_CALL_LogFormatUtil:String
    Field SPECIAL_MESSAGE_LogFormatUtil:String
    Field stringUtil_LogFormatUtil_t:StringUtil
    Field exceptionUtil_LogFormatUtil_t:ExceptionUtil
    Field nullUtil_LogFormatUtil_t:NullUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogFormatUtil()
        Self.timeStampUtil_LogFormatUtil_t = TimeStampUtil_S.getInstance()
        Self.commonSeps_LogFormatUtil_t = CommonSeps_S.getInstance()
        Self.NONE_LogFormatUtil = "None"
        Self.LOG_ERROR_LogFormatUtil = "~nLog-Error: "
        Self.EMPTY_LogFormatUtil = "Empty"
        Self.STACK_TRACE_LogFormatUtil = "~nStack Trace: "
        Self.TIME_LogFormatUtil = "Time: "
        Self.CLASS_NAME_LogFormatUtil = Self.commonSeps_LogFormatUtil_t.SPACE
        Self.FUNCTION_CALL_LogFormatUtil = CommonLabels_S.getInstance().COLON_SEP
        Self.SPECIAL_MESSAGE_LogFormatUtil = "> "
        Self.stringUtil_LogFormatUtil_t = StringUtil_S.getInstance()
        Self.exceptionUtil_LogFormatUtil_t = ExceptionUtil_S.getInstance()
        Self.nullUtil_LogFormatUtil_t = NullUtil_S.getInstance()
    End Method
    

    Method jinit_LogFormatUtil:LogFormatUtil()
        Self.jfields_LogFormatUtil()
        Return Self
    End Method
    

    Method get:String(className:String, functionName:String, specialMessage:String, exception:Object)
        Local stringBuffer:StringMaker = Self.getF(className, functionName)
        stringBuffer.append(Self.getO(exception))
        stringBuffer.append(Self.SPECIAL_MESSAGE_LogFormatUtil)
        stringBuffer.append(specialMessage)
        stringBuffer.append(Self.commonSeps_LogFormatUtil_t.NEW_LINE)
        Return stringBuffer.toString()
    End Method
    

    Method getS:String(className:String, functionName:String, specialMessage:String)
        Local stringBuffer:StringMaker = Self.getF(className, functionName)
        stringBuffer.append(Self.SPECIAL_MESSAGE_LogFormatUtil)
        stringBuffer.append(specialMessage)
        stringBuffer.append(Self.commonSeps_LogFormatUtil_t.NEW_LINE)
        Return stringBuffer.toString()
    End Method
    

    Method getF:StringMaker(className:String, functionName:String)
        If functionName = Null Then
            functionName = Self.NONE_LogFormatUtil
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.TIME_LogFormatUtil)
        stringBuffer.append(Self.timeStampUtil_LogFormatUtil_t.getAsString())
        stringBuffer.append(Self.CLASS_NAME_LogFormatUtil)
        stringBuffer.append(className)
        stringBuffer.append(Self.FUNCTION_CALL_LogFormatUtil)
        stringBuffer.append(functionName)
        Return stringBuffer
    End Method
    

    Method getO:String(exception:Object)
        If exception <> Self.nullUtil_LogFormatUtil_t.NULL_OBJECT Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.LOG_ERROR_LogFormatUtil)
            Local exceptionAsString:String = exception.toString()
            If exceptionAsString <> Null Then
                stringBuffer.append(exceptionAsString)
            Else
                stringBuffer.append(Self.EMPTY_LogFormatUtil)
            End If
            stringBuffer.append(Self.STACK_TRACE_LogFormatUtil)
            If exception <> Self.nullUtil_LogFormatUtil_t.NULL_OBJECT Then
                stringBuffer.append(Self.exceptionUtil_LogFormatUtil_t.getStackTrace(Throwable(exception)))
            Else
                stringBuffer.append(Self.stringUtil_LogFormatUtil_t.NULL_STRING)
            End If
            Return stringBuffer.toString()
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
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

