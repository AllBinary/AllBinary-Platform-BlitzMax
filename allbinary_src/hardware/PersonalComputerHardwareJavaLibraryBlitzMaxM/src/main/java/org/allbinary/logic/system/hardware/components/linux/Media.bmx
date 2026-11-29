' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface MediaInterface

Type Media Extends JObject Implements HardwareComponentInterface, MediaInterface
    Field data_Media:String
    

    Method jinit_Media:Media(data:String)
        Self.data_Media = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Media
    End Method
End Type

Type Media_S
    Global jinst:Media_S

    Function jc:Media_S()
        If jinst = Null Then
            jinst = New Media_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

