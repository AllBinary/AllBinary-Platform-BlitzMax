' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.android
' juses LogUtil TsUtil SystemProperties OperatingSystems Exception AndroidOS CommonStrings NoOperatingSystem

Type AndroidOperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil
    Field tsUtil_AndroidOperatingSystemFactory_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidOperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tsUtil_AndroidOperatingSystemFactory_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_AndroidOperatingSystemFactory:AndroidOperatingSystemFactory()
        Self.jfields_AndroidOperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Try
            Local GenericOperatingSystem_l:GenericOperatingSystem
            Local systemProperties_l:SystemProperties = SystemProperties_S.getInstance()
            Local osName:String = systemProperties_l.getName()
            If Self.tsUtil_AndroidOperatingSystemFactory_t.compareTo(osName, OperatingSystems_S.getInstance().ANDROID) = 0 Then
                GenericOperatingSystem_l = New AndroidOS.jinit_AndroidOS()
            Else
                If OperatingSystems_S.getInstance().isUnknownSpecificOSAllowed() Then
                    GenericOperatingSystem_l = New AndroidOS.jinit_AndroidOS()
                Else
                    Throw New Exception.jinit_Exception("Specific Android OS Not Supported: " + osName)
                End If
            End If
            Return GenericOperatingSystem_l
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put("Failed to get OperatingSystem returning NoOperatingSystem", Self, commonStrings_l.GET_INSTANCE, e)
            Return NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        End Try
        Return Null
    End Method
End Type

Type AndroidOperatingSystemFactory_S
    Global jinst:AndroidOperatingSystemFactory_S
    Field instance:AndroidOperatingSystemFactory

    Function jc:AndroidOperatingSystemFactory_S()
        If jinst = Null Then
            jinst = New AndroidOperatingSystemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AndroidOperatingSystemFactory.jinit_AndroidOperatingSystemFactory()
    End Method
    

    Function getInstance:AndroidOperatingSystemFactory()
        Return AndroidOperatingSystemFactory_S.jc().instance
    End Function
End Type

