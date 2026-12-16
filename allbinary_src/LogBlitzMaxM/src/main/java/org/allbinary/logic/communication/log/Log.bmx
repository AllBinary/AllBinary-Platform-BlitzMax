' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil CommonStrings

Type Log Extends JObject
    Field logFormatUtil_Log_t:LogFormatUtil
    Field specialMessage_Log:String
    Field anyType_Log:Object
    Field functionName_Log:String
    Field exception_Log_t:Object

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Log()
        Self.logFormatUtil_Log_t = LogFormatUtil_S.getInstance()
    End Method
    

    Method jinit_Log:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Self.jfields_Log()
        Self.specialMessage_Log = specialMessage
        Self.anyType_Log = anyType
        Self.functionName_Log = functionName
        Self.exception_Log_t = exception
        Return Self
    End Method
    

    Method getSpecialMessage:String()
        Return Self.specialMessage_Log
    End Method
    

    Method getObject:Object()
        Return Self.anyType_Log
    End Method
    

    Method getFunctionName:String()
        Return Self.functionName_Log
    End Method
    

    Method getThrowable:Object()
        Return Self.exception_Log_t
    End Method
    

    Method toString:String()
        Local className:String = CommonStrings_S.getInstance().EMPTY
        Local clazz:String = JR.className(Self.anyType_Log)
        If clazz <> Null Then
            className = clazz
        End If
        Return Self.logFormatUtil_Log_t.get(className, Self.functionName_Log, Self.specialMessage_Log, Self.exception_Log_t)
    End Method
End Type

Type Log_S
    Global jinst:Log_S

    Function jc:Log_S()
        If jinst = Null Then
            jinst = New Log_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

