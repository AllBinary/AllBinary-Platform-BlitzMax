' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses

Type EventStrings Extends JObject
    Field PERFORMANCE_MESSAGE:String
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String
    Field FIRE_EVENT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EventStrings()
        Self.PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization"
        Self.TOTAL_LISTENERS = "Total Listeners: "
        Self.LISTENER_LABEL = " Listener: "
        Self.FIRE_EVENT = "fireEvent"
    End Method

    Method jinit_EventStrings:EventStrings()
        Self.jfields_EventStrings()
        Return Self
    End Method
End Type

Type EventStrings_S
    Global jinst:EventStrings_S
    Field instance:EventStrings

    Function jc:EventStrings_S()
        If jinst = Null Then
            jinst = New EventStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EventStrings.jinit_EventStrings()
    End Method
    

    Function getInstance:EventStrings()
        Return EventStrings_S.jc().instance
    End Function
End Type

