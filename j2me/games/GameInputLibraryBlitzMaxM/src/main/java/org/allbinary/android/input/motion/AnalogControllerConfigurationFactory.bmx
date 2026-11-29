' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses ScaleFactorFactory AnalogControllerConfigurationEvent AnalogControllerConfigurationEventHandler Exception

Type AnalogControllerConfigurationFactory Extends JObject
    Field SCALE_FACTOR:Int
    Field SCALE_VALUE:Int
    Field available_AnalogControllerConfigurationFactory:Int
    Field analogControllerConfigurationEvent_AnalogControllerConfigurationFactory_t:AnalogControllerConfigurationEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnalogControllerConfigurationFactory()
        Self.SCALE_FACTOR = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_FACTOR
        Self.SCALE_VALUE = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_VALUE
        Self.analogControllerConfigurationEvent_AnalogControllerConfigurationFactory_t = New AnalogControllerConfigurationEvent.jinit_AnalogControllerConfigurationEvent(Self)
    End Method
    

    Method jinit_AnalogControllerConfigurationFactory:AnalogControllerConfigurationFactory()
        Self.jfields_AnalogControllerConfigurationFactory()
        Return Self
    End Method
    

    Method isAvailable:Int()
        Return Self.available_AnalogControllerConfigurationFactory
    End Method
    

    Method setAvailable(available:Int)
        Self.available_AnalogControllerConfigurationFactory = available
        AnalogControllerConfigurationEventHandler_S.getInstance().fireEvent(Self.analogControllerConfigurationEvent_AnalogControllerConfigurationFactory_t)
    End Method
End Type

Type AnalogControllerConfigurationFactory_S
    Global jinst:AnalogControllerConfigurationFactory_S
    Field instance:AnalogControllerConfigurationFactory

    Function jc:AnalogControllerConfigurationFactory_S()
        If jinst = Null Then
            jinst = New AnalogControllerConfigurationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnalogControllerConfigurationFactory.jinit_AnalogControllerConfigurationFactory()
    End Method
    

    Function getInstance:AnalogControllerConfigurationFactory()
        Return AnalogControllerConfigurationFactory_S.jc().instance
    End Function
End Type

