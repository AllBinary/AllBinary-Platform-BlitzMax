' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface MonitorInterface

Type Monitor Extends JObject Implements HardwareComponentInterface, MonitorInterface
    Field data_Monitor:String
    

    Method jinit_Monitor:Monitor(data:String)
        Self.data_Monitor = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Monitor
    End Method
End Type

Type Monitor_S
    Global jinst:Monitor_S

    Function jc:Monitor_S()
        If jinst = Null Then
            jinst = New Monitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

