' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses Exception

Type InitException Extends Exception
    

    Method jinit_InitException:InitException()
        Self.jinit_Exception()
        Return Self
    End Method
    

    Method jinit_InitException:InitException(msg:String)
        Self.jinit_Exception(msg)
        Return Self
    End Method
End Type

Type InitException_S
    Global jinst:InitException_S

    Function jc:InitException_S()
        If jinst = Null Then
            jinst = New InitException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

