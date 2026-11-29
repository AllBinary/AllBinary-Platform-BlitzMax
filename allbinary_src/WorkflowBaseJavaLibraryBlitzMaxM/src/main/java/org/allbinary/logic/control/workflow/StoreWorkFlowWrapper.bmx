' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses WorkFlowWrapper LogUtil Method_ LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type StoreWorkFlowWrapper Extends WorkFlowWrapper
    ' logUtil is the field of WorkFlowWrapper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreWorkFlowWrapper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreWorkFlowWrapper:StoreWorkFlowWrapper(anyType:Object)
        Self.jinit_WorkFlowWrapper(anyType)
        Self.jfields_StoreWorkFlowWrapper()
        Return Self
    End Method
    

    Method getStoreName:String()
        Try
            Local helperClass:String = JR.className(Self.getWorkFlowObject())
            Local method__l:Method_ = helperClass.getMethod("getStoreName", Null)
            Local result:String = String(method__l.invoke(Self.getWorkFlowObject(), Null))
            Return result
        Catch e:Exception
            Local error:String = "Reflection Exception"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getStoreName()", e)
            End If
            Throw New Exception.jinit_Exception(error)
        End Try
        Return ""
    End Method
End Type

Type StoreWorkFlowWrapper_S
    Global jinst:StoreWorkFlowWrapper_S

    Function jc:StoreWorkFlowWrapper_S()
        If jinst = Null Then
            jinst = New StoreWorkFlowWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

