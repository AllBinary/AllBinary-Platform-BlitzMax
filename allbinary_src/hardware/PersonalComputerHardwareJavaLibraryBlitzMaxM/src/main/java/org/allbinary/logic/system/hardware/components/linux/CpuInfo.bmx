' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses

Type CpuInfo Extends JObject
    Field name_CpuInfo:String
    

    Method jinit_CpuInfo:CpuInfo(name:String)
        Self.name_CpuInfo = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_CpuInfo
    End Method
End Type

Type CpuInfo_S
    Global jinst:CpuInfo_S
    Field PROCESSOR:CpuInfo
    Field VENDORID:CpuInfo
    Field CPUFAMILY:CpuInfo
    Field MODEL:CpuInfo
    Field MODELNAME:CpuInfo
    Field STEPPING:CpuInfo
    Field CPUMHZ:CpuInfo
    Field CACHESIZE:CpuInfo
    Field FDIVBUG:CpuInfo
    Field HLTBUG:CpuInfo
    Field F00FBUG:CpuInfo
    Field COMABUG:CpuInfo
    Field FPU:CpuInfo
    Field FPUEXCEPTION:CpuInfo
    Field CPUIDLEVEL:CpuInfo
    Field WP:CpuInfo
    Field FLAGS:CpuInfo
    Field BOGOMIPS:CpuInfo

    Function jc:CpuInfo_S()
        If jinst = Null Then
            jinst = New CpuInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PROCESSOR = New CpuInfo.jinit_CpuInfo("processor")
        Self.VENDORID = New CpuInfo.jinit_CpuInfo("vendor_id")
        Self.CPUFAMILY = New CpuInfo.jinit_CpuInfo("cpu family")
        Self.MODEL = New CpuInfo.jinit_CpuInfo("model")
        Self.MODELNAME = New CpuInfo.jinit_CpuInfo("model name")
        Self.STEPPING = New CpuInfo.jinit_CpuInfo("stepping")
        Self.CPUMHZ = New CpuInfo.jinit_CpuInfo("cpu MHz")
        Self.CACHESIZE = New CpuInfo.jinit_CpuInfo("cache size")
        Self.FDIVBUG = New CpuInfo.jinit_CpuInfo("fdiv_bug")
        Self.HLTBUG = New CpuInfo.jinit_CpuInfo("hlt_bug")
        Self.F00FBUG = New CpuInfo.jinit_CpuInfo("f00f_bug")
        Self.COMABUG = New CpuInfo.jinit_CpuInfo("coma_bug")
        Self.FPU = New CpuInfo.jinit_CpuInfo("fpu")
        Self.FPUEXCEPTION = New CpuInfo.jinit_CpuInfo("fpu_exception")
        Self.CPUIDLEVEL = New CpuInfo.jinit_CpuInfo("cache size")
        Self.WP = New CpuInfo.jinit_CpuInfo("yes")
        Self.FLAGS = New CpuInfo.jinit_CpuInfo("flags")
        Self.BOGOMIPS = New CpuInfo.jinit_CpuInfo("bogomips")
    End Method
End Type

