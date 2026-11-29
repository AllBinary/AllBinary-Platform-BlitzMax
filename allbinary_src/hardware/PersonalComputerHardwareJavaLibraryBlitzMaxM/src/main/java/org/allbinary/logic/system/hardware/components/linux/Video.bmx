' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface VideoInterface

Type Video Extends JObject Implements HardwareComponentInterface, VideoInterface
    Field data_Video:String
    

    Method jinit_Video:Video(data:String)
        Self.data_Video = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Video
    End Method
End Type

Type Video_S
    Global jinst:Video_S

    Function jc:Video_S()
        If jinst = Null Then
            jinst = New Video_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

