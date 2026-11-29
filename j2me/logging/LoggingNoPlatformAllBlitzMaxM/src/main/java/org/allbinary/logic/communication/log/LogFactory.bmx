' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses RuntimeException Log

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
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
    

    Function getInstance:Log(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
    

    Function getInstanceF:Log(specialMessage:String, anyType:Object, functionName:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
End Type

