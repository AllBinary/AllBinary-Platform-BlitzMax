' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.linux
' juses HardwareInterface Exception RuntimeException MediaInterface BridgeInterface CpuInterface EthernetInterface FireWireInterface HardDriveControllerInterface HardDriveInterface MachineAccessControlAddressInterface MonitorInterface UsbInterface VideoInterface HardwareComponentInterface StringUtil StdUtil ABHashtable

Type LinuxHardware Extends JObject Implements HardwareInterface
    

    Method jinit_LinuxHardware:LinuxHardware()
        Return Self
    End Method
    

    Method getMultimedia:MediaInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getBridge:BridgeInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCpu:CpuInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getEthernet:EthernetInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getFireWire:FireWireInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHardDriveController:HardDriveControllerInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHardDrive:HardDriveInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getMachineAccessControlAddress:MachineAccessControlAddressInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getMonitor:MonitorInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getUsb:UsbInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getVideo:VideoInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getComponent:HardwareComponentInterface(index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method toString:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method compareTo:Int(hardwareInterface_l:HardwareInterface)
        Return True
    End Method
    

    Method difference:ABHashtable(hardwareInterface_l:HardwareInterface)
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method isNextHardware:Int(nextLine:String)
        Return False
    End Method
End Type

Type LinuxHardware_S
    Global jinst:LinuxHardware_S

    Function jc:LinuxHardware_S()
        If jinst = Null Then
            jinst = New LinuxHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

