' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchScreenFactory

Type TouchScreenTypeFactory Extends JObject
    

    Method jinit_TouchScreenTypeFactory:TouchScreenTypeFactory()
        Local touchScreenFactory_l:TouchScreenFactory = TouchScreenFactory_S.getInstance()
        touchScreenFactory_l.setTouch(False)
        Return Self
    End Method
End Type

Type TouchScreenTypeFactory_S
    Global jinst:TouchScreenTypeFactory_S
    Field instance:TouchScreenTypeFactory

    Function jc:TouchScreenTypeFactory_S()
        If jinst = Null Then
            jinst = New TouchScreenTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchScreenTypeFactory.jinit_TouchScreenTypeFactory()
    End Method
    

    Function getInstance:TouchScreenTypeFactory()
        Return TouchScreenTypeFactory_S.jc().instance
    End Function
End Type

