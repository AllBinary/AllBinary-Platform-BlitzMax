' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses NoButtonsTouchInputFactory BaseTouchInput

Type TouchButtonsBuilderFactory Extends JObject

    Method jinit_TouchButtonsBuilderFactory:TouchButtonsBuilderFactory()
        Return Self
    End Method
    

    Method getInstance:BaseTouchInput()
        Return NoButtonsTouchInputFactory_S.getInstance()
    End Method
End Type

Type TouchButtonsBuilderFactory_S
    Global jinst:TouchButtonsBuilderFactory_S
    Field NO_TOUCH_BUTTON_BUILDER_FACTORY:TouchButtonsBuilderFactory

    Function jc:TouchButtonsBuilderFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonsBuilderFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_TOUCH_BUTTON_BUILDER_FACTORY = New TouchButtonsBuilderFactory.jinit_TouchButtonsBuilderFactory()
    End Method
End Type

