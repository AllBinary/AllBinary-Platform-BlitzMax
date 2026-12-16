' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.event
' juses BasicEventHandler BasicArrayListD BasicArrayList AnalogControllerConfigurationEventListenerInterface EventListenerInterface AnalogControllerConfigurationEvent EventStrings Exception AllBinaryEventObject

Type AnalogControllerConfigurationEventHandler Extends BasicEventHandler
    Field list_AnalogControllerConfigurationEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnalogControllerConfigurationEventHandler()
        Self.list_AnalogControllerConfigurationEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AnalogControllerConfigurationEventHandler:AnalogControllerConfigurationEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_AnalogControllerConfigurationEventHandler()
        Return Self
    End Method
    

    Method addListener(analogControllerConfigurationEventListenerInterface_l:AnalogControllerConfigurationEventListenerInterface)
        If (Not Self.list_AnalogControllerConfigurationEventHandler_t.contains(analogControllerConfigurationEventListenerInterface_l)) Then
            Self.list_AnalogControllerConfigurationEventHandler_t.add(analogControllerConfigurationEventListenerInterface_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_AnalogControllerConfigurationEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_AnalogControllerConfigurationEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_AnalogControllerConfigurationEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput:AnalogControllerConfigurationEventListenerInterface = AnalogControllerConfigurationEventListenerInterface(Self.list_AnalogControllerConfigurationEventHandler_t.objectArray[index])
                playerGameInput.onAnalogControllerConfigurationEvent(AnalogControllerConfigurationEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local analogControllerConfigurationEventListenerInterface_l:AnalogControllerConfigurationEventListenerInterface = (AnalogControllerConfigurationEventListenerInterface(eventListenerInterface_l))
        analogControllerConfigurationEventListenerInterface_l.onAnalogControllerConfigurationEvent(AnalogControllerConfigurationEvent(eventObject))
    End Method
End Type

Type AnalogControllerConfigurationEventHandler_S
    Global jinst:AnalogControllerConfigurationEventHandler_S
    Field instance:AnalogControllerConfigurationEventHandler

    Function jc:AnalogControllerConfigurationEventHandler_S()
        If jinst = Null Then
            jinst = New AnalogControllerConfigurationEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnalogControllerConfigurationEventHandler.jinit_AnalogControllerConfigurationEventHandler()
    End Method
    

    Function getInstance:AnalogControllerConfigurationEventHandler()
        Return AnalogControllerConfigurationEventHandler_S.jc().instance
    End Function
End Type

