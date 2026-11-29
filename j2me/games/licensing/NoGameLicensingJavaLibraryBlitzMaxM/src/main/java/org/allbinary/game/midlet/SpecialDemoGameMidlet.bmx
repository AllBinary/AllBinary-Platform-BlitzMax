' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses DemoGameMidlet ClientInformationFactory LicenseLoadingType LicensedDemoSetupFactory LicenseCheckRunnableFactory LicenseServerInitFileUtil

Type SpecialDemoGameMidlet Extends DemoGameMidlet
    

    Method jinit_SpecialDemoGameMidlet:SpecialDemoGameMidlet(clientInformationFactory_l:ClientInformationFactory, licenseLoadingType_l:LicenseLoadingType, demoSetupFactory:LicensedDemoSetupFactory, licenseCheckRunnableFactory_l:LicenseCheckRunnableFactory)
        Self.jinit_DemoGameMidlet(clientInformationFactory_l)
        Return Self
    End Method
    

    Method initView()
    End Method
    

    Method preInit()
        New LicenseServerInitFileUtil.jinit_LicenseServerInitFileUtil().init()
    End Method
End Type

Type SpecialDemoGameMidlet_S
    Global jinst:SpecialDemoGameMidlet_S

    Function jc:SpecialDemoGameMidlet_S()
        If jinst = Null Then
            jinst = New SpecialDemoGameMidlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

