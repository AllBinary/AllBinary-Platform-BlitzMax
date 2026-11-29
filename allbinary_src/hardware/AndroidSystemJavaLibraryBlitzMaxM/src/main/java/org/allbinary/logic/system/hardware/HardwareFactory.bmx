' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses LogUtil TsUtil OperatingSystems AndroidHardware Exception CommonStrings NoHardware HardwareInterface GenericOperatingSystem

Type HardwareFactory Extends JObject
    Field logUtil_t:LogUtil
    Field tsUtil_HardwareFactory_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HardwareFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tsUtil_HardwareFactory_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_HardwareFactory:HardwareFactory()
        Self.jfields_HardwareFactory()
        Return Self
    End Method
    

    Method getInstance:HardwareInterface(os:GenericOperatingSystem)
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            If Self.tsUtil_HardwareFactory_t.compareTo(os.getName(), operatingSystems_l.ANDROID) = 0 Then
                Return New AndroidHardware.jinit_AndroidHardware()
            ElseIf Self.tsUtil_HardwareFactory_t.compareTo(os.getName(), operatingSystems_l.HARMONY) = 0 Then
                Return New AndroidHardware.jinit_AndroidHardware()
            End If
            Throw New Exception.jinit_Exception("No Hardware Imp for: " + os.getName())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put("Ignoring Exception Returning NoHardware", Self, commonStrings_l.GET_INSTANCE, e)
            Return New NoHardware.jinit_NoHardware()
        End Try
        Return Null
    End Method
End Type

Type HardwareFactory_S
    Global jinst:HardwareFactory_S
    Field instance:HardwareFactory

    Function jc:HardwareFactory_S()
        If jinst = Null Then
            jinst = New HardwareFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HardwareFactory.jinit_HardwareFactory()
    End Method
    

    Function getInstance:HardwareFactory()
        Return HardwareFactory_S.jc().instance
    End Function
End Type

