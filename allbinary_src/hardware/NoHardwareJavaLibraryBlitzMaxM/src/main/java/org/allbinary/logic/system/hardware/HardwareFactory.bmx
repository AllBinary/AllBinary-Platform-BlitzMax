' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses NoHardware HardwareInterface Exception OperatingSystemInterface

Type HardwareFactory Extends JObject
    Field SINGLETON_HardwareFactory:HardwareInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HardwareFactory()
        Self.SINGLETON_HardwareFactory = NoHardware_S.getInstance()
    End Method
    

    Method jinit_HardwareFactory:HardwareFactory()
        Self.jfields_HardwareFactory()
        Return Self
    End Method
    

    Method getInstance:HardwareInterface(os:OperatingSystemInterface)
        Try
            Return Self.SINGLETON_HardwareFactory
        Catch e:Exception
            Throw e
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

