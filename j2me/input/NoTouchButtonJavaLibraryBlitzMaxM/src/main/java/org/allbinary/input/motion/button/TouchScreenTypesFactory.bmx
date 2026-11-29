' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchScreenType

Type TouchScreenTypesFactory Extends JObject
    Field FINGER:TouchScreenType
    Field NOTOUCH:TouchScreenType
    Field STYLUS:TouchScreenType
    Field UNDEFINED:TouchScreenType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchScreenTypesFactory()
        Self.FINGER = New TouchScreenType.jinit_TouchScreenType("Finger")
        Self.NOTOUCH = New TouchScreenType.jinit_TouchScreenType("No Touch")
        Self.STYLUS = New TouchScreenType.jinit_TouchScreenType("Stylus")
        Self.UNDEFINED = New TouchScreenType.jinit_TouchScreenType("Undefined")
    End Method

    Method jinit_TouchScreenTypesFactory:TouchScreenTypesFactory()
        Self.jfields_TouchScreenTypesFactory()
        Return Self
    End Method
End Type

Type TouchScreenTypesFactory_S
    Global jinst:TouchScreenTypesFactory_S
    Field instance:TouchScreenTypesFactory

    Function jc:TouchScreenTypesFactory_S()
        If jinst = Null Then
            jinst = New TouchScreenTypesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchScreenTypesFactory.jinit_TouchScreenTypesFactory()
    End Method
    

    Function getInstance:TouchScreenTypesFactory()
        Return TouchScreenTypesFactory_S.jc().instance
    End Function
End Type

