' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Logger LogFormatUtil PreLogUtil CommonStrings Level Exception Log

Type LogUtil Extends JObject
    Field logger_LogUtil_t:Logger
    Field logFormatUtil_LogUtil_t:LogFormatUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.logger_LogUtil_t = Logger_S.getLogger("LogUtil".getName())
        Self.logFormatUtil_LogUtil_t = LogFormatUtil_S.getInstance()
    End Method
    

    Method jinit_LogUtil:LogUtil()
        Self.jfields_LogUtil()
        Return Self
    End Method
    

    Method init()
        PreLogUtil_S.put("Loggin Initialized", Self, "init()")
    End Method
    

    Method putL(log_l:Log)
        Local exception_l:Object = log_l.getThrowable()
        Try
            If exception_l <> Null Then
                Local specialMessage:String = log_l.getSpecialMessage()
                Local anyType:Object = log_l.getObject()
                Local functionName:String = log_l.getFunctionName()
                Local className:String = CommonStrings_S.getInstance().EMPTY
                Local clazz:String = JR.className(anyType)
                If clazz <> Null Then
                    className = clazz
                End If
                Local message:String = Self.logFormatUtil_LogUtil_t.get(className, functionName, specialMessage, exception_l)
                Self.logger_LogUtil_t.log(Level_S.jc().INFO, message)
            End If
        Catch e:Exception
        End Try
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception_l:Object)
        Try
            Local className:String = CommonStrings_S.getInstance().EMPTY
            Local clazz:String = JR.className(anyType)
            If clazz <> Null Then
                className = clazz
            End If
            Local message:String = Self.logFormatUtil_LogUtil_t.getS(className, functionName, specialMessage)
            If exception_l <> Null Then
                Self.logger_LogUtil_t.log(Level_S.jc().SEVERE, message, exception_l)
            Else
                Self.logger_LogUtil_t.log(Level_S.jc().INFO, message)
            End If
        Catch e:Exception
        End Try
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

