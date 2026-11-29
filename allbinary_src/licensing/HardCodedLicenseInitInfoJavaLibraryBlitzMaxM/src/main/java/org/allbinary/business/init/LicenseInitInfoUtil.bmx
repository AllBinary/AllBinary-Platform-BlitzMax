' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses LicenseInitInfo Exception

Type LicenseInitInfoUtil Extends JObject
    Field INITFILENAME:String
    Field ABOUT:String
    Field PRIVACY_POLICY:String
    Field OFFICIAL_ALLBINARY_SERVICES_SERVER_LicenseInitInfoUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseInitInfoUtil()
        Self.INITFILENAME = "licenseinitdata.dat"
        Self.ABOUT = "about"
        Self.PRIVACY_POLICY = "privacy_policy"
        Self.OFFICIAL_ALLBINARY_SERVICES_SERVER_LicenseInitInfoUtil = "https://services.allbinary.com/LicServ/serverssl.php"
    End Method
    

    Method setFilePath(filePath:String)
    End Method
    

    Method jinit_LicenseInitInfoUtil:LicenseInitInfoUtil()
        Self.jfields_LicenseInitInfoUtil()
        Return Self
    End Method
    

    Method write(initData:LicenseInitInfo)
    End Method
    

    Method read:LicenseInitInfo()
        Return Self.readAgain(0)
    End Method
    

    Method readAgain:LicenseInitInfo(initializeCounter:Int)
        Local licenseInitInfo_l:LicenseInitInfo = New LicenseInitInfo.jinit_LicenseInitInfo()
        licenseInitInfo_l.clearServers()
        licenseInitInfo_l.addServer(Self.OFFICIAL_ALLBINARY_SERVICES_SERVER_LicenseInitInfoUtil)
        Return licenseInitInfo_l
    End Method
End Type

Type LicenseInitInfoUtil_S
    Global jinst:LicenseInitInfoUtil_S
    Field instance:LicenseInitInfoUtil

    Function jc:LicenseInitInfoUtil_S()
        If jinst = Null Then
            jinst = New LicenseInitInfoUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseInitInfoUtil.jinit_LicenseInitInfoUtil()
    End Method
    

    Function getInstance:LicenseInitInfoUtil()
        Return LicenseInitInfoUtil_S.jc().instance
    End Function
End Type

