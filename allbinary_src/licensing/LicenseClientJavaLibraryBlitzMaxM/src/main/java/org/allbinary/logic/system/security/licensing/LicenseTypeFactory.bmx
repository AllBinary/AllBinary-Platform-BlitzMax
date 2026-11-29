' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LicenseType CommonStrings

Type LicenseTypeFactory Extends JObject
    Field UNKNOWN:LicenseType
    Field DEMO:LicenseType
    Field NORMAL:LicenseType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseTypeFactory()
        Self.UNKNOWN = New LicenseType.jinit_LicenseType(CommonStrings_S.getInstance().UNKNOWN)
        Self.DEMO = New LicenseType.jinit_LicenseType("Demo")
        Self.NORMAL = New LicenseType.jinit_LicenseType("Normal")
    End Method

    Method jinit_LicenseTypeFactory:LicenseTypeFactory()
        Self.jfields_LicenseTypeFactory()
        Return Self
    End Method
    

    Method getInstance:LicenseType(name:String)
        If (Self.DEMO.getName()).Compare(name) = 0 Then
            Return Self.DEMO
        ElseIf (Self.NORMAL.getName()).Compare(name) = 0 Then
            Return Self.NORMAL
        End If
        Return Self.UNKNOWN
    End Method
End Type

Type LicenseTypeFactory_S
    Global jinst:LicenseTypeFactory_S
    Field instance:LicenseTypeFactory

    Function jc:LicenseTypeFactory_S()
        If jinst = Null Then
            jinst = New LicenseTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseTypeFactory.jinit_LicenseTypeFactory()
    End Method
    

    Function getInstance:LicenseTypeFactory()
        Return LicenseTypeFactory_S.jc().instance
    End Function
End Type

