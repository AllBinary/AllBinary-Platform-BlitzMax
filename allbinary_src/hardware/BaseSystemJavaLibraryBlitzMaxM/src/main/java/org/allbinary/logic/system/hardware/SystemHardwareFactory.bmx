' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses LogUtil CommonStrings NoHardware HardwareInterface HardwareFactory Exception GenericOperatingSystem StringMaker StringUtil

Type SystemHardwareFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_SystemHardwareFactory_t:CommonStrings
    Field hardwareInterface_SystemHardwareFactory_t:HardwareInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SystemHardwareFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SystemHardwareFactory_t = CommonStrings_S.getInstance()
        Self.hardwareInterface_SystemHardwareFactory_t = NoHardware_S.getInstance()
    End Method
    

    Method jinit_SystemHardwareFactory:SystemHardwareFactory()
        Self.jfields_SystemHardwareFactory()
        Return Self
    End Method
    

    Method getInstance:HardwareInterface(operatingSystemInterface:GenericOperatingSystem)
        Try
            If Self.hardwareInterface_SystemHardwareFactory_t = NoHardware_S.getInstance() Then
                Self.hardwareInterface_SystemHardwareFactory_t = HardwareFactory_S.getInstance().getInstance(operatingSystemInterface)
            End If
            Self.logUtil_t.putF("Found Hardware", Self, Self.commonStrings_SystemHardwareFactory_t.CONSTRUCTOR_t)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_SystemHardwareFactory_t.EXCEPTION_t, Self, Self.commonStrings_SystemHardwareFactory_t.CONSTRUCTOR_t, e)
        End Try
        Return Self.hardwareInterface_SystemHardwareFactory_t
    End Method
End Type

Type SystemHardwareFactory_S
    Global jinst:SystemHardwareFactory_S
    Field instance:SystemHardwareFactory

    Function jc:SystemHardwareFactory_S()
        If jinst = Null Then
            jinst = New SystemHardwareFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SystemHardwareFactory.jinit_SystemHardwareFactory()
    End Method
    

    Function getInstance:SystemHardwareFactory()
        Return SystemHardwareFactory_S.jc().instance
    End Function
    

    Function static_toString:String()
        Local systemHardwareFactory_l:SystemHardwareFactory = SystemHardwareFactory_S.getInstance()
        Local osBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        osBuffer.append("Hardware Info: ~n")
        If systemHardwareFactory_l.hardwareInterface_SystemHardwareFactory_t <> Null Then
            osBuffer.append(systemHardwareFactory_l.hardwareInterface_SystemHardwareFactory_t.toString())
        Else
            osBuffer.append(StringUtil_S.getInstance().NULL_STRING)
        End If
        Return osBuffer.toString()
    End Function
End Type

