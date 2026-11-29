' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses DemoSetup

Type LicensedDemoSetupFactory Extends JObject

    Method jinit_LicensedDemoSetupFactory:LicensedDemoSetupFactory()
        Return Self
    End Method
    

    Method getInstance:DemoSetup()
        Return New DemoSetup.jinit_DemoSetup()
    End Method
End Type

Type LicensedDemoSetupFactory_S
    Global jinst:LicensedDemoSetupFactory_S

    Function jc:LicensedDemoSetupFactory_S()
        If jinst = Null Then
            jinst = New LicensedDemoSetupFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

