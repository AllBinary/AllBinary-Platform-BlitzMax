' Generated Code Do Not Modify
' package org.allbinary
' juses ResourceUtil AndroidResources LicenseInitInfoUtil JInteger PartnerIdentifierFileUtil

Type AllBinaryAndroidGameInitializationUtil Extends JObject

    Method jinit_AllBinaryAndroidGameInitializationUtil:AllBinaryAndroidGameInitializationUtil()
        Return Self
    End Method
End Type

Type AllBinaryAndroidGameInitializationUtil_S
    Global jinst:AllBinaryAndroidGameInitializationUtil_S

    Function jc:AllBinaryAndroidGameInitializationUtil_S()
        If jinst = Null Then
            jinst = New AllBinaryAndroidGameInitializationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function init()
        Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
        Local androidResources_l:AndroidResources = AndroidResources_S.getInstance()
        Local licenseInitInfoUtil_l:LicenseInitInfoUtil = LicenseInitInfoUtil_S.getInstance()
        resourceUtil_l.addResource(licenseInitInfoUtil_l.INITFILENAME, JInteger_S.valueOf(androidResources_l.raw_t.licenseinitdata))
        resourceUtil_l.addResource(PartnerIdentifierFileUtil_S.getInstance().FILE_NAME, JInteger_S.valueOf(androidResources_l.raw_t.partner))
        resourceUtil_l.addResource(licenseInitInfoUtil_l.ABOUT, JInteger_S.valueOf(androidResources_l.raw_t.about))
    End Function
End Type

