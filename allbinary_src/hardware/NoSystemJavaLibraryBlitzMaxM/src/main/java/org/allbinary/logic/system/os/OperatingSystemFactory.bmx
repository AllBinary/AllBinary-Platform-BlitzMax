' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses LogUtil NoOperatingSystem GenericOperatingSystem CommonStrings StringMaker JSystem Exception

Type OperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil
    Field genericOperatingSystem_OperatingSystemFactory_t:GenericOperatingSystem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.genericOperatingSystem_OperatingSystemFactory_t = NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
    End Method
    

    Method jinit_OperatingSystemFactory:OperatingSystemFactory()
        Self.jfields_OperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local osString:String = New StringMaker.jinit_StringMaker().append("OperatingSystem Info: ").append(Self.genericOperatingSystem_OperatingSystemFactory_t.toString()).toString()
            JR.out_println(osString)
            Self.logUtil_t.putF(osString, Self, commonStrings_l.GET_INSTANCE)
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
        End Try
        Return Self.genericOperatingSystem_OperatingSystemFactory_t
    End Method
End Type

Type OperatingSystemFactory_S
    Global jinst:OperatingSystemFactory_S
    Field instance:OperatingSystemFactory

    Function jc:OperatingSystemFactory_S()
        If jinst = Null Then
            jinst = New OperatingSystemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OperatingSystemFactory.jinit_OperatingSystemFactory()
    End Method
    

    Function getInstance:OperatingSystemFactory()
        Return OperatingSystemFactory_S.jc().instance
    End Function
End Type

