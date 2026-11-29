' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Paint PorterDuffColorFilter PorterDuff Image BasicColor

Type ImageModifierUtil Extends JObject
    Field paint_t:Paint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageModifierUtil()
        Self.paint_t = New Paint.jinit_Paint(Paint_S.jc().ANTI_ALIAS_FLAG)
    End Method

    Method jinit_ImageModifierUtil:ImageModifierUtil()
        Self.jfields_ImageModifierUtil()
        Return Self
    End Method
    

    Method setColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        Self.paint_t.setColorFilter(New PorterDuffColorFilter.jinit_PorterDuffColorFilter(basicColor_l.intValue(), PorterDuff_S.jc().Mode.SRC_IN))
    End Method
    

    Method changeColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        Self.paint_t.setColorFilter(New PorterDuffColorFilter.jinit_PorterDuffColorFilter(basicColor_l.intValue(), PorterDuff_S.jc().Mode.SRC_IN))
    End Method
    

    Method setAlpha(originalImage:Image, image_l:Image, imageIndex:Int, alphaInt:Int)
        If alphaInt <> Self.paint_t.getAlpha() Then
            Self.paint_t.setAlpha(alphaInt)
        End If
    End Method
    

    Method getImageArray:Image[](originalImageArray:Image[])
        Return originalImageArray
    End Method
    

    Method handleImage(imageArray:Image[], index:Int, image_l:Image)
    End Method
    

    Method reset()
    End Method
End Type

Type ImageModifierUtil_S
    Global jinst:ImageModifierUtil_S

    Function jc:ImageModifierUtil_S()
        If jinst = Null Then
            jinst = New ImageModifierUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstanceOrCreate:ImageModifierUtil()
        Return New ImageModifierUtil.jinit_ImageModifierUtil()
    End Function
End Type

