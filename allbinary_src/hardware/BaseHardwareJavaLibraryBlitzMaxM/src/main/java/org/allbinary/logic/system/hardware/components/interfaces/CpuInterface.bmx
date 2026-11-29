' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface CpuInterface
    Method getProcessor:String()
    Method getVendorId:String()
    Method getCpuFamily:String()
    Method getModel:String()
    Method getModelName:String()
    Method getStepping:String()
    Method getCpuSpeed:String()
    Method getCacheSize:String()
    Method compareTo:Int(cpuInterface_l:CpuInterface)
End Interface

Type CpuInterface_S
    Global jinst:CpuInterface_S

    Function jc:CpuInterface_S()
        If jinst = Null Then
            jinst = New CpuInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

