' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses LogUtil CommonStrings NoOperatingSystem GenericOperatingSystem OperatingSystems SystemProperties Exception StringMaker LogConfigTypes LogConfigTypeFactory SolarisOperatingSystemFactory WindowsOperatingSystemFactory LinuxOperatingSystemFactory LogFactory StringUtil Log JSystem

Type OperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_OperatingSystemFactory_t:CommonStrings
    Field genericOperatingSystem_OperatingSystemFactory_t:GenericOperatingSystem
    Field hasDetected_OperatingSystemFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_OperatingSystemFactory_t = CommonStrings_S.getInstance()
        Self.genericOperatingSystem_OperatingSystemFactory_t = NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        Self.hasDetected_OperatingSystemFactory = False
    End Method
    

    Method jinit_OperatingSystemFactory:OperatingSystemFactory()
        Self.jfields_OperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            Local systemProperties_l:SystemProperties = SystemProperties_S.getInstance()
            Local osName:String = systemProperties_l.getName()
            Local osArch:String = systemProperties_l.getArch()
            Local osVersion:String = systemProperties_l.getVersion()
            If (Not Self.hasDetected_OperatingSystemFactory) Then
                Self.logUtil_t.putF("osName: " + osName, Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE)
                Self.hasDetected_OperatingSystemFactory = True
                If JR.indexOf(osName, operatingSystems_l.LINUX) >= 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                        Self.logUtil_t.putF("Found a Linux OS", Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE)
                    End If
                    Self.genericOperatingSystem_OperatingSystemFactory_t = LinuxOperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                ElseIf JR.indexOf(osName, operatingSystems_l.WINDOWS) >= 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                        Self.logUtil_t.putF("Found a Windows OS", Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE)
                    End If
                    Self.genericOperatingSystem_OperatingSystemFactory_t = WindowsOperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                ElseIf JR.indexOf(osName, operatingSystems_l.SOLARIS) >= 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                        Self.logUtil_t.putF("Found a Solaris OS", Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE)
                    End If
                    Self.genericOperatingSystem_OperatingSystemFactory_t = SolarisOperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                Else
                    Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("OS Not Supported: ").append(osName).toString())
                End If
                Local log_l:Log = LogFactory_S.getInstanceF(New StringMaker.jinit_StringMaker().append("OperatingSystem Info: ").append(StringUtil_S.getInstance().toString(Self.genericOperatingSystem_OperatingSystemFactory_t)).toString(), Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE)
                JR.out_println(log_l.toString())
                Self.logUtil_t.putL(log_l)
            End If
            Return Self.genericOperatingSystem_OperatingSystemFactory_t
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_OperatingSystemFactory_t.EXCEPTION_t, Self, Self.commonStrings_OperatingSystemFactory_t.GET_INSTANCE, e)
            End If
            Return NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        End Try
        Return Null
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

