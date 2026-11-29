' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image BasicColor

Type ImageModifierUtil Extends JObject

    Method jinit_ImageModifierUtil:ImageModifierUtil()
        Return Self
    End Method
    

    Method setColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
    End Method
    

    Method changeColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
    End Method
    

    Method setAlpha(originalImage:Image, image_l:Image, imageIndex:Int, alphaInt:Int)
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
    Field instance:ImageModifierUtil

    Function jc:ImageModifierUtil_S()
        If jinst = Null Then
            jinst = New ImageModifierUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageModifierUtil.jinit_ImageModifierUtil()
    End Method
    

    Function getInstanceOrCreate:ImageModifierUtil()
        Return ImageModifierUtil_S.jc().instance
    End Function
End Type

