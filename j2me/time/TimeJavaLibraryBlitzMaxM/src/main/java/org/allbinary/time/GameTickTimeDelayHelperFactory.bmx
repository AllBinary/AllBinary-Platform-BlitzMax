' Generated Code Do Not Modify
' package org.allbinary.time
' juses GameTickTimeDelayHelper

Type GameTickTimeDelayHelperFactory Extends JObject
    

    Method jinit_GameTickTimeDelayHelperFactory:GameTickTimeDelayHelperFactory()
        Return Self
    End Method
End Type

Type GameTickTimeDelayHelperFactory_S
    Global jinst:GameTickTimeDelayHelperFactory_S
    Field instance:GameTickTimeDelayHelper

    Function jc:GameTickTimeDelayHelperFactory_S()
        If jinst = Null Then
            jinst = New GameTickTimeDelayHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameTickTimeDelayHelper.jinit_GameTickTimeDelayHelper(-1)
    End Method
    

    Function getInstance:GameTickTimeDelayHelper()
        Return GameTickTimeDelayHelperFactory_S.jc().instance
    End Function
End Type

