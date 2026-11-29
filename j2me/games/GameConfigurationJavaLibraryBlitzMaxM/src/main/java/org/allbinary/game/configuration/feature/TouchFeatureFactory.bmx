' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses TouchFeature

Type TouchFeatureFactory Extends JObject
    Field TOUCH_ENABLED:TouchFeature
    Field SHOW_SCREEN_BUTTONS:TouchFeature
    Field AUTO_HIDE_SHOW_SCREEN_BUTTONS:TouchFeature
    Field HIDE_SCREEN_BUTTONS:TouchFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchFeatureFactory()
        Self.TOUCH_ENABLED = New TouchFeature.jinit_TouchFeature("Touch Enabled")
        Self.SHOW_SCREEN_BUTTONS = New TouchFeature.jinit_TouchFeature("Show")
        Self.AUTO_HIDE_SHOW_SCREEN_BUTTONS = New TouchFeature.jinit_TouchFeature("Auto Hide (One Level)")
        Self.HIDE_SCREEN_BUTTONS = New TouchFeature.jinit_TouchFeature("Hide")
    End Method
    

    Method jinit_TouchFeatureFactory:TouchFeatureFactory()
        Self.jfields_TouchFeatureFactory()
        Return Self
    End Method
End Type

Type TouchFeatureFactory_S
    Global jinst:TouchFeatureFactory_S
    Field instance:TouchFeatureFactory

    Function jc:TouchFeatureFactory_S()
        If jinst = Null Then
            jinst = New TouchFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchFeatureFactory.jinit_TouchFeatureFactory()
    End Method
    

    Function getInstance:TouchFeatureFactory()
        Return TouchFeatureFactory_S.jc().instance
    End Function
End Type

