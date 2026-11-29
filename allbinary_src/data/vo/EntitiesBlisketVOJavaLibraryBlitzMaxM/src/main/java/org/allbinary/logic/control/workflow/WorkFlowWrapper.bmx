' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses WorkFlowInterface LogUtil CommonStrings Method_ LogConfigTypes LogConfigTypeFactory Exception JInteger

Type WorkFlowWrapper Extends JObject Implements WorkFlowInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field anyType_WorkFlowWrapper:Object

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowWrapper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_WorkFlowWrapper:WorkFlowWrapper(anyType:Object)
        Self.jfields_WorkFlowWrapper()
        Self.anyType_WorkFlowWrapper = anyType
        Return Self
    End Method
    

    Method getWorkFlowObject:Object()
        Return Self.anyType_WorkFlowWrapper
    End Method
    

    Method getName:String()
        Try
            Local helperClass:String = JR.className(Self.anyType_WorkFlowWrapper)
            Local method__l:Method_ = helperClass.getMethod("getName", Null)
            Local result:String = String(method__l.invoke(Self.anyType_WorkFlowWrapper, Null))
            Return result
        Catch e:Exception
            Local error:String = "Reflection Exception"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getName()", e)
            End If
            Throw New Exception.jinit_Exception(error)
        End Try
        Return ""
    End Method
    

    Method getStoreName:String()
        Try
            Local helperClass:String = JR.className(Self.anyType_WorkFlowWrapper)
            Local method__l:Method_ = helperClass.getMethod("getStoreName", Null)
            Local result:String = String(method__l.invoke(Self.anyType_WorkFlowWrapper, Null))
            Return result
        Catch e:Exception
            Local error:String = "Reflection Exception"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getStoreName()", e)
            End If
            Throw New Exception.jinit_Exception(error)
        End Try
        Return ""
    End Method
    

    Method process:JInteger()
        Try
            Local helperClass:String = JR.className(Self.anyType_WorkFlowWrapper)
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.PROCESS, Null)
            Local result:JInteger = JInteger(method__l.invoke(Self.anyType_WorkFlowWrapper, Null))
            Return result
        Catch e:Exception
            Local error:String = "Reflection Exception"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Throw New Exception.jinit_Exception(error)
        End Try
        Return Null
    End Method
End Type

Type WorkFlowWrapper_S
    Global jinst:WorkFlowWrapper_S

    Function jc:WorkFlowWrapper_S()
        If jinst = Null Then
            jinst = New WorkFlowWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

