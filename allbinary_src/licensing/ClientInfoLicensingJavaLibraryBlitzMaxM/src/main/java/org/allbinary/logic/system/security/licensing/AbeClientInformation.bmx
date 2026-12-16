' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses ClientInformation LogUtil OperatingSystemFactory LicenseInitInfoUtil LicenseInitInfo StringValidationUtil CommonStrings PreLogUtil StringMaker Exception

Type AbeClientInformation Extends ClientInformation
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeClientInformation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AbeClientInformation:AbeClientInformation(name:String, version:String, specialName:String, shortName:String)
        Self.jinit_ClientInformation(name, version, specialName, shortName)
        Self.jfields_AbeClientInformation()
        Return Self
    End Method
    

    Method init()
        Try
            Self.setOperatingSystemInterface(OperatingSystemFactory_S.getInstance().getOperatingSystemInstance())
            Local licenseInitInfo_l:LicenseInitInfo = LicenseInitInfoUtil_S.getInstance().read()
            Self.setLicenseId(licenseInitInfo_l.getLicenseId())
            Self.setLicenseServers(licenseInitInfo_l.getServerList())
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If stringValidationUtil_l.isEmpty(Self.getLicenseId()) Then
                Local NONE:String = "No License Id"
                Self.setLicenseId(NONE)
            End If
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Special Name: ").append(Self.getSpecialName()).toString(), Self, commonStrings_l.CONSTRUCTOR_t)
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
    End Method
End Type

Type AbeClientInformation_S
    Global jinst:AbeClientInformation_S

    Function jc:AbeClientInformation_S()
        If jinst = Null Then
            jinst = New AbeClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

