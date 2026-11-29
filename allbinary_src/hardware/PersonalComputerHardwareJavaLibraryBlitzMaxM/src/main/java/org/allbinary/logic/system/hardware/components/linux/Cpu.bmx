' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses CpuInterface HardwareComponentInterface LogUtil CommonStrings HashMap Exception LineNumberReader LogConfigTypes LogConfigTypeFactory StringMaker FileReader StdUtil SubDirectory AbFile FilePathData BasicArrayList CpuInfo CommonLabels CommonSeps

Type Cpu Extends JObject Implements CpuInterface, HardwareComponentInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field CPUFILE_Cpu:String
    Field cpuHashMap_Cpu:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Cpu()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.CPUFILE_Cpu = "/proc/cpuinfo"
    End Method
    

    Method jinit_Cpu:Cpu(filePath:String)
        Self.jfields_Cpu()
        Self.init(filePath)
        Return Self
    End Method
    

    Method jinit_Cpu:Cpu()
        Self.jfields_Cpu()
        Self.init(Self.CPUFILE_Cpu)
        Return Self
    End Method
    

    Method init(filePath:String)
        Local lineNumberReader_l:LineNumberReader = Null
        Try
            Self.init(lineNumberReader_l, filePath)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append("Cpu Data: ").append(Self.toString()).toString(), Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
    End Method
    

    Method init(lineNumberReader_l:LineNumberReader, filePath:String)
        Try
            Local fileReader_l:FileReader = New FileReader.jinit_FileReader(filePath)
            lineNumberReader_l = New LineNumberReader.jinit_LineNumberReader(fileReader_l)
            Self.cpuHashMap_Cpu = StdUtil_S.getInstance().createHashMap()
            If lineNumberReader_l = Null Then
                Local fileVector:BasicArrayList = SubDirectory_S.getInstance().search(filePath, AbFile_S.createAbFile(FilePathData_S.getInstance().PATH_START))
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OS) Then
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Cpu File BasicArrayList Size: ").appendint(fileVector.size()).toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
                End If
                If (Not fileVector.isEmpty()) Then
                    Local file:AbFile = AbFile(fileVector.get(0))
                    lineNumberReader_l = New LineNumberReader.jinit_LineNumberReader(New FileReader.jinit_FileReader(file.getPath()))
                End If
            End If
            If lineNumberReader_l <> Null Then
                Local nextLine:String = lineNumberReader_l.readLine()
                #jl1
                While nextLine <> Null
                    Local index:Int = JR.indexOf(nextLine, Chr(Asc(":")))
                    If index >= 0 Then
                        Local key:String = (nextLine)[0..index]
                        Local valueIndex:Int = index + 1
                        Local value:String = (nextLine)[valueIndex..(nextLine).Length]
                        If JR.indexOf(key, CpuInfo_S.jc().PROCESSOR.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().PROCESSOR, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().VENDORID.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().VENDORID, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().CPUFAMILY.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().CPUFAMILY, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().MODEL.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().MODEL, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().MODELNAME.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().MODELNAME, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().STEPPING.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().STEPPING, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().CPUMHZ.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().CPUMHZ, value)
                        End If
                        If JR.indexOf(key, CpuInfo_S.jc().CACHESIZE.toString()) >= 0 Then
                            Self.cpuHashMap_Cpu.put(CpuInfo_S.jc().CACHESIZE, value)
                        End If
                    End If
                    nextLine = lineNumberReader_l.readLine()
                Wend
            End If
        Finally
            If lineNumberReader_l <> Null Then
                lineNumberReader_l.close()
            End If
        End Try
    End Method
    

    Method getProcessor:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().PROCESSOR))
    End Method
    

    Method getVendorId:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().VENDORID))
    End Method
    

    Method getCpuFamily:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().CPUFAMILY))
    End Method
    

    Method getModel:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().MODEL))
    End Method
    

    Method getModelName:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().MODELNAME))
    End Method
    

    Method getStepping:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().STEPPING))
    End Method
    

    Method getCpuSpeed:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().CPUMHZ))
    End Method
    

    Method getCacheSize:String()
        Return String(Self.cpuHashMap_Cpu.get(CpuInfo_S.jc().CACHESIZE))
    End Method
    

    Method compareTo:Int(cpuInterface_l:CpuInterface)
        Return True
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        stringMaker_l.append(CpuInfo_S.jc().PROCESSOR.toString()).append(commonLabels_l.COLON_SEP).append(Self.getProcessor())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().VENDORID.toString()).append(commonLabels_l.COLON_SEP).append(Self.getVendorId())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().CPUFAMILY.toString()).append(commonLabels_l.COLON_SEP).append(Self.getCpuFamily())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().MODEL.toString()).append(commonLabels_l.COLON_SEP).append(Self.getModel())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().MODELNAME.toString()).append(commonLabels_l.COLON_SEP).append(Self.getModelName())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().STEPPING.toString()).append(commonLabels_l.COLON_SEP).append(Self.getStepping())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().CPUMHZ.toString()).append(commonLabels_l.COLON_SEP).append(Self.getCpuSpeed())
        stringMaker_l.append(commonSeps_l.NEW_LINE)
        stringMaker_l.append(CpuInfo_S.jc().CACHESIZE.toString()).append(commonLabels_l.COLON_SEP).append(Self.getCacheSize())
        Return stringMaker_l.toString()
    End Method
End Type

Type Cpu_S
    Global jinst:Cpu_S

    Function jc:Cpu_S()
        If jinst = Null Then
            jinst = New Cpu_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

