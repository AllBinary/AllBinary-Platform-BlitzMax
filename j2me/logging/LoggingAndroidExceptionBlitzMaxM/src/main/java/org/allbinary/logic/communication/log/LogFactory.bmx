' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Log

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
    

    Function getInstance:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Return New Log.jinit_Log(specialMessage, anyType, functionName, exception)
    End Function
    

    Function getInstanceF:Log(specialMessage:String, anyType:Object, functionName:String)
        Return Null
    End Function
    

    Function getInstanceSE:Log(specialMessage:String, className:String, functionName:String, exception:Object)
        Return LogFactory_S.getInstance(specialMessage, className, functionName, exception)
    End Function
End Type

