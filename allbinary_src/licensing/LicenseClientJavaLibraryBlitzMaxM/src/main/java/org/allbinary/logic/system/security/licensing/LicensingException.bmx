' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses Exception

Type LicensingException Extends Exception
    

    Method jinit_LicensingException:LicensingException()
        Self.jinit_Exception()
        Return Self
    End Method
    

    Method jinit_LicensingException:LicensingException(msg:String)
        Self.jinit_Exception(msg)
        Return Self
    End Method
End Type

Type LicensingException_S
    Global jinst:LicensingException_S
    Field serialVersionUID:Long

    Function jc:LicensingException_S()
        If jinst = Null Then
            jinst = New LicensingException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.serialVersionUID = 1:Long
    End Method
End Type

