' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.event
' juses AllBinaryEventObject

Type AnalogControllerConfigurationEvent Extends AllBinaryEventObject
    

    Method jinit_AnalogControllerConfigurationEvent:AnalogControllerConfigurationEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
End Type

Type AnalogControllerConfigurationEvent_S
    Global jinst:AnalogControllerConfigurationEvent_S

    Function jc:AnalogControllerConfigurationEvent_S()
        If jinst = Null Then
            jinst = New AnalogControllerConfigurationEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

