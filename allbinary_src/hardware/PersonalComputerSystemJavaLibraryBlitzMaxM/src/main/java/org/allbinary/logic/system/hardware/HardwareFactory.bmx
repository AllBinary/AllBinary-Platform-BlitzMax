' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses OperatingSystems WindowsHardware HardwareInterface LinuxHardware Exception GenericOperatingSystem

Type HardwareFactory Extends JObject
    

    Method jinit_HardwareFactory:HardwareFactory()
        Return Self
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
    

    Function getInstance:HardwareInterface(os:GenericOperatingSystem)
        Try
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            If (os.getName()).Compare(operatingSystems_l.LINUX) = 0 Then
                Return HardwareInterface(New LinuxHardware.jinit_LinuxHardware())
            ElseIf JR.indexOf(os.getName(), operatingSystems_l.WINDOWS) >= 0 Then
                Return HardwareInterface(New WindowsHardware.jinit_WindowsHardware())
            End If
            Throw New Exception.jinit_Exception("No Hardware Imp for: " + os.getName())
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Function
End Type

