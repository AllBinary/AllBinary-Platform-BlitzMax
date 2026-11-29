' Generated Code Do Not Modify
' package org.allbinary.time
' juses StupidTimer

Type LicenseStupidTimerFactory Extends JObject

    Method jinit_LicenseStupidTimerFactory:LicenseStupidTimerFactory()
        Return Self
    End Method
End Type

Type LicenseStupidTimerFactory_S
    Global jinst:LicenseStupidTimerFactory_S
    Field instance:StupidTimer

    Function jc:LicenseStupidTimerFactory_S()
        If jinst = Null Then
            jinst = New LicenseStupidTimerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StupidTimer.jinit_StupidTimer()
    End Method
    

    Function getInstance:StupidTimer()
        Return LicenseStupidTimerFactory_S.jc().instance
    End Function
End Type

