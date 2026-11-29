' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.event
' juses EventListenerInterface AnalogControllerConfigurationEvent Exception

Interface AnalogControllerConfigurationEventListenerInterface Extends EventListenerInterface
    Method onAnalogControllerConfigurationEvent(analogControllerConfigurationEvent_l:AnalogControllerConfigurationEvent)
End Interface

Type AnalogControllerConfigurationEventListenerInterface_S
    Global jinst:AnalogControllerConfigurationEventListenerInterface_S

    Function jc:AnalogControllerConfigurationEventListenerInterface_S()
        If jinst = Null Then
            jinst = New AnalogControllerConfigurationEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

