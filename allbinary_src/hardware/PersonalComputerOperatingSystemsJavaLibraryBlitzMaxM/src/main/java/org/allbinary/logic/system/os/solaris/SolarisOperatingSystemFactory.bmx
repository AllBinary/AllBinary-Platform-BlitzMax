' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.solaris
' juses LogUtil OperatingSystems SystemProperties GenericOperatingSystem Exception SolarisOS LogConfigTypes LogConfigTypeFactory CommonStrings NoOperatingSystem

Type SolarisOperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SolarisOperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SolarisOperatingSystemFactory:SolarisOperatingSystemFactory()
        Self.jfields_SolarisOperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            Local osName:String = SystemProperties_S.getInstance().getName()
            Local operatingSystemInterface:GenericOperatingSystem
            If (osName).Compare(operatingSystems_l.SOLARIS) = 0 Then
                operatingSystemInterface = New SolarisOS.jinit_SolarisOS()
            Else
                If operatingSystems_l.isUnknownSpecificOSAllowed() Then
                    operatingSystemInterface = New SolarisOS.jinit_SolarisOS()
                Else
                    Throw New Exception.jinit_Exception("Specific Solaris OS Not Supported: " + osName)
                End If
            End If
            Return operatingSystemInterface
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        End Try
        Return Null
    End Method
End Type

Type SolarisOperatingSystemFactory_S
    Global jinst:SolarisOperatingSystemFactory_S
    Field instance:SolarisOperatingSystemFactory

    Function jc:SolarisOperatingSystemFactory_S()
        If jinst = Null Then
            jinst = New SolarisOperatingSystemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SolarisOperatingSystemFactory.jinit_SolarisOperatingSystemFactory()
    End Method
    

    Function getInstance:SolarisOperatingSystemFactory()
        Return SolarisOperatingSystemFactory_S.jc().instance
    End Function
End Type

