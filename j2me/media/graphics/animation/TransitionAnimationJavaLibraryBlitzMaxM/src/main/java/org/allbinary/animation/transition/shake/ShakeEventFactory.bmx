' Generated Code Do Not Modify
' package org.allbinary.animation.transition.shake
' juses ShakeEvent

Type ShakeEventFactory Extends JObject
    Field MICRO:ShakeEvent
    Field SMALL:ShakeEvent
    Field MEDIUM:ShakeEvent
    Field LARGE:ShakeEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShakeEventFactory()
        Self.MICRO = New ShakeEvent.jinit_ShakeEvent()
        Self.SMALL = New ShakeEvent.jinit_ShakeEvent()
        Self.MEDIUM = New ShakeEvent.jinit_ShakeEvent()
        Self.LARGE = New ShakeEvent.jinit_ShakeEvent()
    End Method

    Method jinit_ShakeEventFactory:ShakeEventFactory()
        Self.jfields_ShakeEventFactory()
        Return Self
    End Method
    

    Method init()
    End Method
End Type

Type ShakeEventFactory_S
    Global jinst:ShakeEventFactory_S
    Field instance:ShakeEventFactory

    Function jc:ShakeEventFactory_S()
        If jinst = Null Then
            jinst = New ShakeEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShakeEventFactory.jinit_ShakeEventFactory()
    End Method
    

    Function getInstance:ShakeEventFactory()
        Return ShakeEventFactory_S.jc().instance
    End Function
End Type

