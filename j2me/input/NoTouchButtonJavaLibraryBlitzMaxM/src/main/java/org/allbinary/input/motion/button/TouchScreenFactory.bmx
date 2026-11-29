' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchScreenTypesFactory TouchScreenType

Type TouchScreenFactory Extends JObject
    Field multiTouch_TouchScreenFactory:Int
    Field touch_TouchScreenFactory:Int
    Field touchScreenType_TouchScreenFactory_t:TouchScreenType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchScreenFactory()
        Self.touchScreenType_TouchScreenFactory_t = TouchScreenTypesFactory_S.getInstance().NOTOUCH
    End Method
    

    Method jinit_TouchScreenFactory:TouchScreenFactory()
        Self.jfields_TouchScreenFactory()
        Return Self
    End Method
    

    Method isMultiTouch:Int()
        Return Self.multiTouch_TouchScreenFactory
    End Method
    

    Method setTouch(touch:Int)
    End Method
    

    Method isTouch:Int()
        Return Self.touch_TouchScreenFactory
    End Method
    

    Method getTouchScreenType:TouchScreenType()
        Return Self.touchScreenType_TouchScreenFactory_t
    End Method
End Type

Type TouchScreenFactory_S
    Global jinst:TouchScreenFactory_S
    Field SINGLETON:TouchScreenFactory

    Function jc:TouchScreenFactory_S()
        If jinst = Null Then
            jinst = New TouchScreenFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New TouchScreenFactory.jinit_TouchScreenFactory()
    End Method
    

    Function getInstance:TouchScreenFactory()
        Return TouchScreenFactory_S.jc().SINGLETON
    End Function
End Type

