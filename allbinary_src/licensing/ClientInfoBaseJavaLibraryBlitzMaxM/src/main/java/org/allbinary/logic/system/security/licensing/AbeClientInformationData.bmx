' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type AbeClientInformationData Extends JObject
    Field KEY_t:String
    Field NAME:String
    Field VERSION:String
    Field SPECIALNAME:String
    Field LICENSEID:String
    Field LICENSE_TYPE:String
    Field PREVIOUSLICENSEID:String
    Field OSNAME:String
    Field OSARCH:String
    Field OSVERSION:String
    Field OS:String
    Field HARDWARE:String
    Field LICENSESERVERS:String
    Field NEWLICENSE:String
    Field ISNEW:String
    Field SPECIAL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeClientInformationData()
        Self.KEY_t = "KEY"
        Self.NAME = "NAME"
        Self.VERSION = "VERSION"
        Self.SPECIALNAME = "SPECIALNAME"
        Self.LICENSEID = "LICENSEID"
        Self.LICENSE_TYPE = "LICENSETYPE"
        Self.PREVIOUSLICENSEID = "PREVIOUSLICENSEID"
        Self.OSNAME = "OSNAME"
        Self.OSARCH = "OSARCH"
        Self.OSVERSION = "OSVERSION"
        Self.OS = "OS"
        Self.HARDWARE = "HARDWARE"
        Self.LICENSESERVERS = "LICENSESERVERS"
        Self.NEWLICENSE = "NEWLICENSE"
        Self.ISNEW = "ISNEW"
        Self.SPECIAL = "SPECIAL"
    End Method
    

    Method jinit_AbeClientInformationData:AbeClientInformationData()
        Self.jfields_AbeClientInformationData()
        Return Self
    End Method
End Type

Type AbeClientInformationData_S
    Global jinst:AbeClientInformationData_S
    Field instance:AbeClientInformationData

    Function jc:AbeClientInformationData_S()
        If jinst = Null Then
            jinst = New AbeClientInformationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbeClientInformationData.jinit_AbeClientInformationData()
    End Method
    

    Function getInstance:AbeClientInformationData()
        Return AbeClientInformationData_S.jc().instance
    End Function
End Type

