' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses InputFeature Features

Type InputFeatureFactory Extends JObject
    Field REMOVE_DUPLICATE_KEY_PRESSES:InputFeature
    Field INPUT_MAPPING:InputFeature
    Field MULTI_KEY_PRESS:InputFeature
    Field SINGLE_KEY_REPEAT_PRESS:InputFeature
    Field SINGLE_KEY_PRESS:InputFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputFeatureFactory()
        Self.REMOVE_DUPLICATE_KEY_PRESSES = New InputFeature.jinit_InputFeature("Remove Duplicate Key Presses")
        Self.INPUT_MAPPING = New InputFeature.jinit_InputFeature("Input Mapping")
        Self.MULTI_KEY_PRESS = New InputFeature.jinit_InputFeature("Multi Key Press")
        Self.SINGLE_KEY_REPEAT_PRESS = New InputFeature.jinit_InputFeature("Single Key Repeat Press")
        Self.SINGLE_KEY_PRESS = New InputFeature.jinit_InputFeature("Single Key Press")
    End Method
    

    Method jinit_InputFeatureFactory:InputFeatureFactory()
        Self.jfields_InputFeatureFactory()
        Return Self
    End Method
    

    Method isSingleKeyProcessing:Int()
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(Self.SINGLE_KEY_REPEAT_PRESS) Or features_l.isFeature(Self.SINGLE_KEY_PRESS) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type InputFeatureFactory_S
    Global jinst:InputFeatureFactory_S
    Field instance:InputFeatureFactory

    Function jc:InputFeatureFactory_S()
        If jinst = Null Then
            jinst = New InputFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputFeatureFactory.jinit_InputFeatureFactory()
    End Method
    

    Function getInstance:InputFeatureFactory()
        Return InputFeatureFactory_S.jc().instance
    End Function
End Type

