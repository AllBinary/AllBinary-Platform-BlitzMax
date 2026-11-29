' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.linux
' juses HardwareInterface LogUtil CommonStrings BasicArrayList Exception Cpu LogConfigTypes LogConfigTypeFactory LineNumberReader BasicArrayListD FileReader SubDirectory AbFile FilePathData StringMaker CommonSeps PCComponentFactory HardwareComponentInterface MediaInterface BridgeInterface CpuInterface EthernetInterface FireWireInterface HardDriveControllerInterface HardDriveInterface MachineAccessControlAddressInterface MonitorInterface UsbInterface VideoInterface StdUtil ABHashtable

Type LinuxHardware Extends JObject Implements HardwareInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field componentInterfaceVector_LinuxHardware:BasicArrayList
    Field videoInterfaceVector_LinuxHardware:BasicArrayList
    Field hardDriveControllerInterfaceVector_LinuxHardware:BasicArrayList
    Field cpuInterfaceVector_LinuxHardware:BasicArrayList
    Field usbInterfaceVector_LinuxHardware:BasicArrayList
    Field ethernetInterfaceVector_LinuxHardware:BasicArrayList
    Field multimediaInterfaceVector_LinuxHardware:BasicArrayList
    Field fireWireInterfaceVector_LinuxHardware:BasicArrayList
    Field bridgeInterfaceVector_LinuxHardware:BasicArrayList
    Field hardDriveInterfaceVector_LinuxHardware:BasicArrayList
    Field macInterfaceVector_LinuxHardware:BasicArrayList
    Field monitorInterfaceVector_LinuxHardware:BasicArrayList
    Field NAME_LinuxHardware:String
    Field MINHARDWARE_LinuxHardware:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LinuxHardware()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.NAME_LinuxHardware = "Linux Hardware Profile"
        Self.MINHARDWARE_LinuxHardware = 5
    End Method
    

    Method jinit_LinuxHardware:LinuxHardware(path:String)
        Self.jfields_LinuxHardware()
        Self.init(path)
        Return Self
    End Method
    

    Method jinit_LinuxHardware:LinuxHardware()
        Self.jfields_LinuxHardware()
        Self.init(LinuxHardware_S.jc().PCIFILE)
        If Self.componentInterfaceVector_LinuxHardware.size() < Self.MINHARDWARE_LinuxHardware Then
            Throw New Exception.jinit_Exception("Not Enough Data For A Valid License On Linux")
        End If
        Local cpu_l:Cpu = New Cpu.jinit_Cpu()
        If cpu_l <> Null Then
            Self.cpuInterfaceVector_LinuxHardware.add(cpu_l)
            Self.componentInterfaceVector_LinuxHardware.add(cpu_l)
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
            Self.logUtil_t.putF("Hardware Data: " + Self.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method init(filePath:String)
        Local lineNumberReader_l:LineNumberReader = Null
        Try
            Self.init(lineNumberReader_l, filePath)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                Self.logUtil_t.put("Hardware Data: " + Self.toString(), Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
    End Method
    

    Method init(lineNumberReader_l:LineNumberReader, filePath:String)
        Try
            Self.componentInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.videoInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.hardDriveControllerInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.cpuInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.usbInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.ethernetInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.multimediaInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.fireWireInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.bridgeInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.hardDriveInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.macInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Self.monitorInterfaceVector_LinuxHardware = New BasicArrayListD.jinit_BasicArrayListD()
            Local pciFile:FileReader = New FileReader.jinit_FileReader(filePath)
            lineNumberReader_l = New LineNumberReader.jinit_LineNumberReader(pciFile)
            If lineNumberReader_l = Null Then
                Local fileVector:BasicArrayList = SubDirectory_S.getInstance().search(filePath, AbFile_S.createAbFile(FilePathData_S.getInstance().PATH_START))
                If (Not fileVector.isEmpty()) Then
                    Local file:AbFile = AbFile(fileVector.get(0))
                    lineNumberReader_l = New LineNumberReader.jinit_LineNumberReader(New FileReader.jinit_FileReader(file.getPath()))
                End If
                If lineNumberReader_l = Null Then
                    Throw New Exception.jinit_Exception("No Linux File Data")
                End If
            End If
            If lineNumberReader_l <> Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                    Self.logUtil_t.putF("PCI File Found", Self, Self.commonStrings_t.CONSTRUCTOR)
                End If
                Local nextLine:String = lineNumberReader_l.readLine()
                #jl1
                While nextLine <> Null
                    If Self.isNextHardware(nextLine) Then
                        Exit jl1
                    End If
                    nextLine = lineNumberReader_l.readLine()
                Wend
                #jl2
                While Self.isNextHardware(nextLine)
                    Local componentData:StringMaker = New StringMaker.jinit_StringMaker()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                        Self.logUtil_t.putF("Found Hardware Device: " + String(Self.componentInterfaceVector_LinuxHardware.size()), Self, Self.commonStrings_t.CONSTRUCTOR)
                    End If
                    componentData.append(nextLine)
                    componentData.append(CommonSeps_S.getInstance().NEW_LINE)
                    nextLine = lineNumberReader_l.readLine()
                    Local componentType:String = PCComponentFactory_S.getInstance().getComponentType(nextLine)
                    #jl3
                    While jr_true
                        componentData.append(nextLine)
                        componentData.append(CommonSeps_S.getInstance().NEW_LINE)
                        nextLine = lineNumberReader_l.readLine()
                        If (nextLine = Null) Or Self.isNextHardware(nextLine) Then
                            Exit jl3
                        End If
                    Wend
                    Local componentInterface:HardwareComponentInterface = PCComponentFactory_S.getInstance().getInstance(componentType, componentData.toString())
                    If componentInterface <> Null Then
                        Self.componentInterfaceVector_LinuxHardware.add(componentInterface)
                    End If
                Wend
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                    Self.logUtil_t.putF("Could not load PCI File", Self, Self.commonStrings_t.CONSTRUCTOR)
                End If
            End If
            lineNumberReader_l.close()
        Finally
            If lineNumberReader_l <> Null Then
                lineNumberReader_l.close()
            End If
        End Try
    End Method
    

    Method getMultimedia:MediaInterface(index:Int)
        Return MediaInterface(Self.multimediaInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getBridge:BridgeInterface(index:Int)
        Return BridgeInterface(Self.bridgeInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getCpu:CpuInterface(index:Int)
        Return CpuInterface(Self.cpuInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getEthernet:EthernetInterface(index:Int)
        Return EthernetInterface(Self.ethernetInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getFireWire:FireWireInterface(index:Int)
        Return FireWireInterface(Self.fireWireInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getHardDriveController:HardDriveControllerInterface(index:Int)
        Return HardDriveControllerInterface(Self.hardDriveControllerInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getHardDrive:HardDriveInterface(index:Int)
        Return HardDriveInterface(Self.hardDriveInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getMachineAccessControlAddress:MachineAccessControlAddressInterface(index:Int)
        Return MachineAccessControlAddressInterface(Self.macInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getMonitor:MonitorInterface(index:Int)
        Return MonitorInterface(Self.monitorInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getUsb:UsbInterface(index:Int)
        Return UsbInterface(Self.usbInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getVideo:VideoInterface(index:Int)
        Return VideoInterface(Self.videoInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method getComponent:HardwareComponentInterface(index:Int)
        Return HardwareComponentInterface(Self.componentInterfaceVector_LinuxHardware.get(index))
    End Method
    

    Method toString:String()
        Local hardwareBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.componentInterfaceVector_LinuxHardware.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local componentInterface:HardwareComponentInterface = HardwareComponentInterface(Self.componentInterfaceVector_LinuxHardware.get(index))
            hardwareBuffer.append("Component ")
            hardwareBuffer.appendint(index)
            hardwareBuffer.append(": ~n")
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
    

    Method isNextHardware:Int(nextLine:String)
        If nextLine <> Null Then
            Local index:Int = JR.indexOf(nextLine, "Bus")
            If (index >= 0) And (index < 4) Then
                Return True
            End If
        End If
        Return False
    End Method
End Type

Type LinuxHardware_S
    Global jinst:LinuxHardware_S
    Field PCIFILE:String

    Function jc:LinuxHardware_S()
        If jinst = Null Then
            jinst = New LinuxHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PCIFILE = "/proc/pci"
    End Method
End Type

