' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.android
' juses HardwareInterface LogUtil CommonStrings BasicArrayListD BasicArrayList Exception NullCloseable Closeable FileReader LineNumberReader UnknownHardware HardwareComponentInterface StringMaker CommonSeps StdUtil ABHashtable

Type AndroidHardware Extends JObject Implements HardwareInterface
    Field logUtil_t:LogUtil
    Field commonStrings_AndroidHardware_t:CommonStrings
    Field componentInterfaceVector_AndroidHardware:BasicArrayList
    Field PROC_BUS_INPUT_DIRECTORY_AndroidHardware:String
    Field DEVICES_AndroidHardware:String
    Field MINHARDWARE_AndroidHardware:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidHardware()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AndroidHardware_t = CommonStrings_S.getInstance()
        Self.componentInterfaceVector_AndroidHardware = New BasicArrayListD.jinit_BasicArrayListD()
        Self.PROC_BUS_INPUT_DIRECTORY_AndroidHardware = "/proc/bus/input/"
        Self.DEVICES_AndroidHardware = Self.PROC_BUS_INPUT_DIRECTORY_AndroidHardware + "devices/"
        Self.MINHARDWARE_AndroidHardware = 3
    End Method
    

    Method jinit_AndroidHardware:AndroidHardware()
        Self.jfields_AndroidHardware()
        Self.init(Self.DEVICES_AndroidHardware)
        Local size:Int = Self.componentInterfaceVector_AndroidHardware.size()
        If size < Self.MINHARDWARE_AndroidHardware Then
            Throw New Exception.jinit_Exception("Not Enough Data For A Valid License On Linux")
        End If
        Return Self
    End Method
    

    Method init(filePath:String)
        Local lineNumberReader_l:Closeable = NullCloseable_S.jc().NULL_CLOSEABLE
        Try
            lineNumberReader_l = Self.get(filePath)
        Catch e:Exception
            Self.logUtil_t.put("Hardware Data: " + Self.toString(), Self, Self.commonStrings_AndroidHardware_t.INIT, e)
            Throw e
        Finally
            If lineNumberReader_l <> Null Then
                lineNumberReader_l.close()
            End If
        End Try
    End Method
    

    Method get:LineNumberReader(filePath:String)
        Self.componentInterfaceVector_AndroidHardware = New BasicArrayListD.jinit_BasicArrayListD()
        Local pciFile:FileReader = New FileReader.jinit_FileReader(filePath)
        Local lineNumberReader_l:LineNumberReader = New LineNumberReader.jinit_LineNumberReader(pciFile)
        Self.logUtil_t.putF("File Found", Self, Self.commonStrings_AndroidHardware_t.CONSTRUCTOR)
        Local nextLine:String = lineNumberReader_l.readLine()
        #jl1
        While nextLine <> Null
            nextLine = lineNumberReader_l.readLine()
            Self.componentInterfaceVector_AndroidHardware.add(New UnknownHardware.jinit_UnknownHardware(nextLine))
        Wend
        Return lineNumberReader_l
    End Method
    

    Method getComponent:HardwareComponentInterface(index:Int)
        Return HardwareComponentInterface(Self.componentInterfaceVector_AndroidHardware.get(index))
    End Method
    

    Method toString:String()
        Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.componentInterfaceVector_AndroidHardware.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local componentInterface:HardwareComponentInterface = HardwareComponentInterface(Self.componentInterfaceVector_AndroidHardware.get(index))
            stringBuilder.append(componentInterface.toString())
            stringBuilder.append(CommonSeps_S.getInstance().NEW_LINE)
                index :+ 1
            Wend
        End If
        Return stringBuilder.toString()
    End Method
    

    Method compareTo:Int(hardwareInterface_l:HardwareInterface)
        Return True
    End Method
    

    Method difference:ABHashtable(hardwareInterface_l:HardwareInterface)
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
End Type

Type AndroidHardware_S
    Global jinst:AndroidHardware_S

    Function jc:AndroidHardware_S()
        If jinst = Null Then
            jinst = New AndroidHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

