' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses CharacterSet

Interface OperatingSystemInterface
    Method getName:String()
    Method getVersion:String()
    Method getArch:String()
    Method getCharacterSet:CharacterSet()
    Method isOverScan:Int()
    Method getOverScanXPercent:Int()
    Method getOverScanYPercent:Int()
    Method isScalable:Int()
    Method isAutoHide:Int()
End Interface

Type OperatingSystemInterface_S
    Global jinst:OperatingSystemInterface_S

    Function jc:OperatingSystemInterface_S()
        If jinst = Null Then
            jinst = New OperatingSystemInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

