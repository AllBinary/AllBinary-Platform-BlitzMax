' Generated Code Do Not Modify
' package org.allbinary.logic.java.exception
' juses Exception ByteArrayOutputStream Throwable

Type ExceptionUtil Extends JObject
    Field PRETEND_EXCEPTION:Exception
    Field NONE_ExceptionUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ExceptionUtil()
        Self.PRETEND_EXCEPTION = New Exception.jinit_Exception("Not Really An Exception")
        Self.NONE_ExceptionUtil = "No Stack Trace"
    End Method
    

    Method jinit_ExceptionUtil:ExceptionUtil()
        Self.jfields_ExceptionUtil()
        Return Self
    End Method
    

    Method getStackTrace:String(e:Throwable)
        Local bs:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
        e.printStackTrace()
        Local output:String = bs.toString()
        If output <> Null Then
            Return JR.newString(output)
        End If
        Return Self.NONE_ExceptionUtil
    End Method
End Type

Type ExceptionUtil_S
    Global jinst:ExceptionUtil_S
    Field instance:ExceptionUtil

    Function jc:ExceptionUtil_S()
        If jinst = Null Then
            jinst = New ExceptionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ExceptionUtil.jinit_ExceptionUtil()
    End Method
    

    Function getInstance:ExceptionUtil()
        Return ExceptionUtil_S.jc().instance
    End Function
End Type

