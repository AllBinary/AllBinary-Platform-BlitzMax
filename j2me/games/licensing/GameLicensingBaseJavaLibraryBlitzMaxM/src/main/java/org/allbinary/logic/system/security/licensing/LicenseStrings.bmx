' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type LicenseStrings Extends JObject
    Field LOCKED:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseStrings()
        Self.LOCKED = "Demo Locked Feature"
    End Method

    Method jinit_LicenseStrings:LicenseStrings()
        Self.jfields_LicenseStrings()
        Return Self
    End Method
End Type

Type LicenseStrings_S
    Global jinst:LicenseStrings_S
    Field instance:LicenseStrings

    Function jc:LicenseStrings_S()
        If jinst = Null Then
            jinst = New LicenseStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseStrings.jinit_LicenseStrings()
    End Method
    

    Function getInstance:LicenseStrings()
        Return LicenseStrings_S.jc().instance
    End Function
End Type

