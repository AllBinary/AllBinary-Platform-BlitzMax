' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput

Type NoButtonsTouchInputFactory Extends JObject

    Method jinit_NoButtonsTouchInputFactory:NoButtonsTouchInputFactory()
        Return Self
    End Method
End Type

Type NoButtonsTouchInputFactory_S
    Global jinst:NoButtonsTouchInputFactory_S
    Field instance:BaseTouchInput

    Function jc:NoButtonsTouchInputFactory_S()
        If jinst = Null Then
            jinst = New NoButtonsTouchInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BaseTouchInput.jinit_BaseTouchInput()
    End Method
    

    Function getInstance:BaseTouchInput()
        Return NoButtonsTouchInputFactory_S.jc().instance
    End Function
End Type

