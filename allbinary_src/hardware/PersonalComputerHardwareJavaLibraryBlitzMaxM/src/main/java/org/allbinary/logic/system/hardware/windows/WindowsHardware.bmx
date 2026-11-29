' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.windows
' juses HardwareInterface BasicArrayList ComponentFactory BasicArrayListD Exception MediaInterface BridgeInterface CpuInterface EthernetInterface FireWireInterface HardDriveControllerInterface HardDriveInterface MachineAccessControlAddressInterface MonitorInterface UsbInterface VideoInterface HardwareComponentInterface StringMaker CommonSeps StdUtil ABHashtable

Type WindowsHardware Extends JObject Implements HardwareInterface
    Field componentInterfaceVector_WindowsHardware:BasicArrayList
    Field videoInterfaceVector_WindowsHardware:BasicArrayList
    Field hardDriveControllerInterfaceVector_WindowsHardware:BasicArrayList
    Field cpuInterfaceVector_WindowsHardware:BasicArrayList
    Field usbInterfaceVector_WindowsHardware:BasicArrayList
    Field ethernetInterfaceVector_WindowsHardware:BasicArrayList
    Field multimediaInterfaceVector_WindowsHardware:BasicArrayList
    Field fireWireInterfaceVector_WindowsHardware:BasicArrayList
    Field bridgeInterfaceVector_WindowsHardware:BasicArrayList
    Field hardDriveInterfaceVector_WindowsHardware:BasicArrayList
    Field macInterfaceVector_WindowsHardware:BasicArrayList
    Field monitorInterfaceVector_WindowsHardware:BasicArrayList
    Field NAME_WindowsHardware:String
    Field MINHARDWARE_WindowsHardware:Int
    Field componentFactory_WindowsHardware_t:ComponentFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WindowsHardware()
        Self.NAME_WindowsHardware = "Windows Hardware Profile"
        Self.MINHARDWARE_WindowsHardware = 0
        Self.componentFactory_WindowsHardware_t = ComponentFactory_S.getInstance()
    End Method
    

    Method jinit_WindowsHardware:WindowsHardware()
        Self.jfields_WindowsHardware()
        Try
            Self.componentInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.videoInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.hardDriveControllerInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.cpuInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.usbInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.ethernetInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.multimediaInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.fireWireInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.bridgeInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.hardDriveInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.macInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.monitorInterfaceVector_WindowsHardware = New BasicArrayListD.jinit_BasicArrayListD()
            If Self.componentInterfaceVector_WindowsHardware.size() < Self.MINHARDWARE_WindowsHardware Then
                Throw New Exception.jinit_Exception("Not Enough Data For A Valid License On Windows")
            End If
        Catch e:Exception
            Throw e
        End Try
        Return Self
    End Method
    

    Method getComponentType:String(component:String)
        If JR.indexOf(component, Self.componentFactory_WindowsHardware_t.ETHERNET.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.ETHERNET.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.BRIDGE.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.BRIDGE.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.IDE.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.IDE.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.MULTIMEDIA.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.MULTIMEDIA.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.SCSI.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.SCSI.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.USB.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.USB.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_WindowsHardware_t.VGA.toString()) >= 0 Then
            Return Self.componentFactory_WindowsHardware_t.VGA.toString()
        Else
            Return ""
        End If
        Return ""
    End Method
    

    Method getMultimedia:MediaInterface(index:Int)
        Return MediaInterface(Self.multimediaInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getBridge:BridgeInterface(index:Int)
        Return BridgeInterface(Self.bridgeInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getCpu:CpuInterface(index:Int)
        Return CpuInterface(Self.cpuInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getEthernet:EthernetInterface(index:Int)
        Return EthernetInterface(Self.ethernetInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getFireWire:FireWireInterface(index:Int)
        Return FireWireInterface(Self.fireWireInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getHardDriveController:HardDriveControllerInterface(index:Int)
        Return HardDriveControllerInterface(Self.hardDriveControllerInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getHardDrive:HardDriveInterface(index:Int)
        Return HardDriveInterface(Self.hardDriveInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getMachineAccessControlAddress:MachineAccessControlAddressInterface(index:Int)
        Return MachineAccessControlAddressInterface(Self.macInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getMonitor:MonitorInterface(index:Int)
        Return MonitorInterface(Self.monitorInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getUsb:UsbInterface(index:Int)
        Return UsbInterface(Self.usbInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getVideo:VideoInterface(index:Int)
        Return VideoInterface(Self.videoInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method getComponent:HardwareComponentInterface(index:Int)
        Return HardwareComponentInterface(Self.componentInterfaceVector_WindowsHardware.get(index))
    End Method
    

    Method toString:String()
        Local hardwareBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.componentInterfaceVector_WindowsHardware.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local componentInterface:HardwareComponentInterface = HardwareComponentInterface(Self.componentInterfaceVector_WindowsHardware.get(index))
            hardwareBuffer.append(componentInterface.toString())
            hardwareBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
                index :+ 1
            Wend
        End If
        Return hardwareBuffer.toString()
    End Method
    

    Method compareTo:Int(hardwareInterface_l:HardwareInterface)
        Return True
    End Method
    

    Method difference:ABHashtable(hardwareInterface_l:HardwareInterface)
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
End Type

Type WindowsHardware_S
    Global jinst:WindowsHardware_S

    Function jc:WindowsHardware_S()
        If jinst = Null Then
            jinst = New WindowsHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

