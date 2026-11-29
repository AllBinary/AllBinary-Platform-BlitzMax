' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Throwable

Type ExceptionFactory Extends JObject

    Method jinit_ExceptionFactory:ExceptionFactory()
        Return Self
    End Method
End Type

Type ExceptionFactory_S
    Global jinst:ExceptionFactory_S

    Function jc:ExceptionFactory_S()
        If jinst = Null Then
            jinst = New ExceptionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createThrowable:Throwable(message:String)
        Return New Throwable.jinit_Throwable(message)
    End Function
End Type

