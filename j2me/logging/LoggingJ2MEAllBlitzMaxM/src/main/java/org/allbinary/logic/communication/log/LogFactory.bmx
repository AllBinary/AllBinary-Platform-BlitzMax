' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses StringUtil NullUtil Log

Type LogFactory Extends JObject

    Method jinit_LogFactory:LogFactory()
        Return Self
    End Method
End Type

Type LogFactory_S
    Global jinst:LogFactory_S

    Function jc:LogFactory_S()
        If jinst = Null Then
            jinst = New LogFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstanceD:Log()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local nullUtil_l:NullUtil = NullUtil_S.getInstance()
        Return New Log.jinit_Log(stringUtil_l.EMPTY_STRING, nullUtil_l.NULL_OBJECT, stringUtil_l.EMPTY_STRING, nullUtil_l.NULL_OBJECT)
    End Function
    

    Function getInstanceNoF:Log(specialMessage:String, anyType:Object, exception:Object)
        Return New Log.jinit_Log(specialMessage, anyType, StringUtil_S.getInstance().EMPTY_STRING, exception)
    End Function
    

    Function getInstance:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Return New Log.jinit_Log(specialMessage, anyType, functionName, exception)
    End Function
    

    Function getInstanceF:Log(specialMessage:String, anyType:Object, functionName:String)
        Local nullUtil_l:NullUtil = NullUtil_S.getInstance()
        Return New Log.jinit_Log(specialMessage, anyType, functionName, nullUtil_l.NULL_OBJECT)
    End Function
End Type

