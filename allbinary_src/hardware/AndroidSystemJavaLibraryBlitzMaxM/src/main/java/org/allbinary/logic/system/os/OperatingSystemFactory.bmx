' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses LogUtil NoOperatingSystem GenericOperatingSystem CommonStrings SystemProperties OperatingSystems Exception StringMaker AndroidOperatingSystemFactory

Type OperatingSystemFactory Extends JObject
    Field logUtil_t:LogUtil
    Field genericOperatingSystem_OperatingSystemFactory_t:GenericOperatingSystem
    Field hasDetected_OperatingSystemFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OperatingSystemFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.genericOperatingSystem_OperatingSystemFactory_t = NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        Self.hasDetected_OperatingSystemFactory = False
    End Method
    

    Method jinit_OperatingSystemFactory:OperatingSystemFactory()
        Self.jfields_OperatingSystemFactory()
        Return Self
    End Method
    

    Method getOperatingSystemInstance:GenericOperatingSystem()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local systemProperties_l:SystemProperties = SystemProperties_S.getInstance()
            Local osName:String = systemProperties_l.getName()
            If (Not Self.hasDetected_OperatingSystemFactory) Then
                Self.hasDetected_OperatingSystemFactory = True
                If JR.indexOf(osName, OperatingSystems_S.getInstance().ANDROID) >= 0 Then
                    Self.logUtil_t.putF("Found a Android OS", Self, commonStrings_l.GET_INSTANCE)
                    Self.genericOperatingSystem_OperatingSystemFactory_t = AndroidOperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Operating System Info: ").append(Self.genericOperatingSystem_OperatingSystemFactory_t.toString()).toString(), Self, commonStrings_l.GET_INSTANCE)
                ElseIf JR.indexOf(osName, OperatingSystems_S.getInstance().HARMONY) >= 0 Then
                    Self.logUtil_t.putF("Found a Harmony OS", Self, commonStrings_l.GET_INSTANCE)
                    Self.genericOperatingSystem_OperatingSystemFactory_t = AndroidOperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Operating System Info: ").append(Self.genericOperatingSystem_OperatingSystemFactory_t.toString()).toString(), Self, commonStrings_l.GET_INSTANCE)
                Else
                    Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("OS Not Supported: ").append(osName).toString())
                End If
            End If
        Catch e:Exception
            Self.genericOperatingSystem_OperatingSystemFactory_t = NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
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

