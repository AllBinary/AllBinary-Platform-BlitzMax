' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LogUtil CommonStrings AbeLicenseInterface AbeClientInformationInterface LicensingException AbeNoLicense AbeLicenseClient AbeClientInformationData IOException Exception Calendar

Type AbeLicenseInterfaceFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_AbeLicenseInterfaceFactory_t:CommonStrings
    Field time_AbeLicenseInterfaceFactory:Long
    Field check_AbeLicenseInterfaceFactory:Int
    Field checkPeriod_AbeLicenseInterfaceFactory:Int
    Field abeLicenseInterface_AbeLicenseInterfaceFactory_t:AbeLicenseInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeLicenseInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AbeLicenseInterfaceFactory_t = CommonStrings_S.getInstance()
        Self.time_AbeLicenseInterfaceFactory = 0:Long
        Self.check_AbeLicenseInterfaceFactory = False
        Self.checkPeriod_AbeLicenseInterfaceFactory = 36000000
        Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = Null
    End Method
    

    Method jinit_AbeLicenseInterfaceFactory:AbeLicenseInterfaceFactory()
        Self.jfields_AbeLicenseInterfaceFactory()
        Return Self
    End Method
    

    Method getLicenseInstance:AbeLicenseInterface(abeClientInformation:AbeClientInformationInterface)
        If Self.isTimeToGetKey() Then
            Return Self.get(abeClientInformation)
        Else
            Return Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t
        End If
        Return Null
    End Method
    

    Method get:AbeLicenseInterface(abeClientInformation:AbeClientInformationInterface)
        Try
            Self.logUtil_t.putF("Getting Keys", Self, Self.commonStrings_AbeLicenseInterfaceFactory_t.GET)
            Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = AbeNoLicense_S.getInstance()
            Local licenseClient:AbeLicenseClient = New AbeLicenseClient.jinit_AbeLicenseClient()
            Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = licenseClient.get(abeClientInformation)
            If Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t <> Null Then
                Self.logUtil_t.putF("Default Key: " + Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t.getKey(AbeClientInformationData_S.getInstance().KEY), Self, Self.commonStrings_AbeLicenseInterfaceFactory_t.GET)
            End If
            Return Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t
        Catch e:IOException
            Self.logUtil_t.put("Licensing IO Error", Self, Self.commonStrings_AbeLicenseInterfaceFactory_t.GET, e)
            Throw New LicensingException.jinit_LicensingException("License Server Connection Error")
        Catch e:Exception
            Self.logUtil_t.put("Licensing Failure", Self, Self.commonStrings_AbeLicenseInterfaceFactory_t.GET, e)
            Throw New LicensingException.jinit_LicensingException("Unknown License Failure: " + JR.className(Self))
        End Try
        Return Null
    End Method
    

    Method isTimeToGetKey:Int()
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local currentTime:Long = calendar_l.getTimeInMillis()
        If ((((Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = Null) Or (Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = AbeNoLicense_S.getInstance())) Or (Not Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t.hasKey())) Or Self.isCheck()) Or ((currentTime - Long(Self.checkPeriod_AbeLicenseInterfaceFactory)) > Self.time_AbeLicenseInterfaceFactory) Then
            Self.abeLicenseInterface_AbeLicenseInterfaceFactory_t = Null
            Self.time_AbeLicenseInterfaceFactory = currentTime
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method setCheck(check:Int)
        Self.check_AbeLicenseInterfaceFactory = check
    End Method
    

    Method isCheck:Int()
        Return Self.check_AbeLicenseInterfaceFactory
    End Method
End Type

Type AbeLicenseInterfaceFactory_S
    Global jinst:AbeLicenseInterfaceFactory_S
    Field SINGLETON:AbeLicenseInterfaceFactory

    Function jc:AbeLicenseInterfaceFactory_S()
        If jinst = Null Then
            jinst = New AbeLicenseInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New AbeLicenseInterfaceFactory.jinit_AbeLicenseInterfaceFactory()
    End Method
    

    Function getInstance:AbeLicenseInterfaceFactory()
        Return AbeLicenseInterfaceFactory_S.jc().SINGLETON
    End Function
End Type

