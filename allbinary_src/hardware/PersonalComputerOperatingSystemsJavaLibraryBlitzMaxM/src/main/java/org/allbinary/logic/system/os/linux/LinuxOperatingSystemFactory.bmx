' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.linux
' juses LogUtil OperatingSystems SystemProperties GenericOperatingSystem Exception LinuxOS LogConfigTypes LogConfigTypeFactory CommonStrings NoOperatingSystem

Type LinuxOperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LinuxOperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LinuxOperatingSystemFactory:LinuxOperatingSystemFactory()
        Self.jfields_LinuxOperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            Local osName:String = SystemProperties_S.getInstance().getName()
            Local operatingSystemInterface:GenericOperatingSystem
            If (osName).Compare(operatingSystems_l.LINUX) = 0 Then
                operatingSystemInterface = New LinuxOS.jinit_LinuxOS()
            Else
                If operatingSystems_l.isUnknownSpecificOSAllowed() Then
                    operatingSystemInterface = New LinuxOS.jinit_LinuxOS()
                Else
                    Throw New Exception.jinit_Exception("Specific Linux OS Not Supported: " + osName)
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

Type LinuxOperatingSystemFactory_S
    Global jinst:LinuxOperatingSystemFactory_S
    Field instance:LinuxOperatingSystemFactory

    Function jc:LinuxOperatingSystemFactory_S()
        If jinst = Null Then
            jinst = New LinuxOperatingSystemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LinuxOperatingSystemFactory.jinit_LinuxOperatingSystemFactory()
    End Method
    

    Function getInstance:LinuxOperatingSystemFactory()
        Return LinuxOperatingSystemFactory_S.jc().instance
    End Function
End Type

