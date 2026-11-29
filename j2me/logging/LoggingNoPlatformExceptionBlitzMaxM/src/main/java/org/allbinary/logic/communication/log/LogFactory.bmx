' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Log StringUtil NullUtil RuntimeException

Type LogFactory Extends JObject

    Method jinit_LogFactory:LogFactory()
        Return Self
    End Method
End Type

Type LogFactory_S
    Global jinst:LogFactory_S
    Field LOG_t:Log

    Function jc:LogFactory_S()
        If jinst = Null Then
            jinst = New LogFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LOG_t = New Log.jinit_Log(StringUtil_S.getInstance().EMPTY_STRING, NullUtil_S.getInstance().NULL_OBJECT, StringUtil_S.getInstance().EMPTY_STRING, NullUtil_S.getInstance().NULL_OBJECT)
    End Method
    

    Function getInstance:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
    

    Function getInstanceF:Log(specialMessage:String, anyType:Object, functionName:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
End Type

