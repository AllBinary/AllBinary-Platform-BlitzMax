' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses GraphicsFeature StringUtil

Type GraphicsFeatureFactory Extends JObject
    Field NONE:GraphicsFeature
    Field TRANSPARENT_IMAGE_CREATION:GraphicsFeature
    Field IMAGE_GRAPHICS:GraphicsFeature
    Field IMAGE_ROTATION_ON_THE_FLY:GraphicsFeature
    Field IMAGE_TO_ARRAY_GRAPHICS:GraphicsFeature
    Field SPRITE_QUARTER_ROTATION_GRAPHICS:GraphicsFeature
    Field SPRITE_FULL_GRAPHICS:GraphicsFeature
    Field VECTOR_GRAPHICS:GraphicsFeature
    Field VECTOR_TO_IMAGE_GRAPHICS:GraphicsFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GraphicsFeatureFactory()
        Self.NONE = New GraphicsFeature.jinit_GraphicsFeature(StringUtil_S.getInstance().NULL_STRING)
        Self.TRANSPARENT_IMAGE_CREATION = New GraphicsFeature.jinit_GraphicsFeature("Transparent Image Creation")
        Self.IMAGE_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("Image Graphics")
        Self.IMAGE_ROTATION_ON_THE_FLY = New GraphicsFeature.jinit_GraphicsFeature("Image Rotated On The Fly")
        Self.IMAGE_TO_ARRAY_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("Image To Array Graphics")
        Self.SPRITE_QUARTER_ROTATION_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("Sprite Quarter Rotation Graphics")
        Self.SPRITE_FULL_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("Sprite Full Rotation Graphics")
        Self.VECTOR_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("BasicArrayList Graphics")
        Self.VECTOR_TO_IMAGE_GRAPHICS = New GraphicsFeature.jinit_GraphicsFeature("BasicArrayList To Image Graphics")
    End Method
    

    Method jinit_GraphicsFeatureFactory:GraphicsFeatureFactory()
        Self.jfields_GraphicsFeatureFactory()
        Return Self
    End Method
End Type

Type GraphicsFeatureFactory_S
    Global jinst:GraphicsFeatureFactory_S
    Field instance:GraphicsFeatureFactory

    Function jc:GraphicsFeatureFactory_S()
        If jinst = Null Then
            jinst = New GraphicsFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GraphicsFeatureFactory.jinit_GraphicsFeatureFactory()
    End Method
    

    Function getInstance:GraphicsFeatureFactory()
        Return GraphicsFeatureFactory_S.jc().instance
    End Function
End Type

