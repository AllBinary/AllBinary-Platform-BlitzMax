' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Log StringUtil NullUtil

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
    

    Function getInstanceNoF:Log(specialMessage:String, anyType:Object, exception:Object)
        Return New Log.jinit_Log(specialMessage, anyType, StringUtil_S.getInstance().EMPTY_STRING, exception)
    End Function
    

    Function getInstance:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Return New Log.jinit_Log(specialMessage, anyType, functionName, exception)
    End Function
    

    Function getInstanceF:Log(specialMessage:String, anyType:Object, functionName:String)
        Return New Log.jinit_Log(specialMessage, anyType, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
End Type

