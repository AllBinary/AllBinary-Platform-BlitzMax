' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.windows
' juses LogUtil OperatingSystems SystemProperties GenericOperatingSystem Exception WindowsOS LogConfigTypes LogConfigTypeFactory CommonStrings NoOperatingSystem

Type WindowsOperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WindowsOperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WindowsOperatingSystemFactory:WindowsOperatingSystemFactory()
        Self.jfields_WindowsOperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            Local osName:String = SystemProperties_S.getInstance().getName()
            Local operatingSystemInterface:GenericOperatingSystem
            If (osName).Compare(operatingSystems_l.WINDOWS_NT) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            ElseIf (osName).Compare(operatingSystems_l.WINDOWS_10) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            ElseIf (osName).Compare(operatingSystems_l.WINDOWS_11) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            ElseIf (osName).Compare(operatingSystems_l.WINDOWS2000) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            ElseIf (osName).Compare(operatingSystems_l.WINDOWS_XP) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            ElseIf (osName).Compare(operatingSystems_l.WINDOWS_VISTA) = 0 Then
                operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
            Else
                If operatingSystems_l.isUnknownSpecificOSAllowed() Then
                    operatingSystemInterface = New WindowsOS.jinit_WindowsOS()
                Else
                    Throw New Exception.jinit_Exception("Specific Windows OS Not Supported: " + osName)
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

Type WindowsOperatingSystemFactory_S
    Global jinst:WindowsOperatingSystemFactory_S
    Field instance:WindowsOperatingSystemFactory

    Function jc:WindowsOperatingSystemFactory_S()
        If jinst = Null Then
            jinst = New WindowsOperatingSystemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WindowsOperatingSystemFactory.jinit_WindowsOperatingSystemFactory()
    End Method
    

    Function getInstance:WindowsOperatingSystemFactory()
        Return WindowsOperatingSystemFactory_S.jc().instance
    End Function
End Type

