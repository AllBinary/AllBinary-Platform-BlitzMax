' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses NullABRunnable ABRunnable SpecialDemoGameMidlet

Type LicenseCheckRunnableFactory Extends JObject

    Method jinit_LicenseCheckRunnableFactory:LicenseCheckRunnableFactory()
        Return Self
    End Method
    

    Method getInstance:ABRunnable(specialDemoGameMidlet_l:SpecialDemoGameMidlet)
        Return NullABRunnable_S.getInstance()
    End Method
End Type

Type LicenseCheckRunnableFactory_S
    Global jinst:LicenseCheckRunnableFactory_S

    Function jc:LicenseCheckRunnableFactory_S()
        If jinst = Null Then
            jinst = New LicenseCheckRunnableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

