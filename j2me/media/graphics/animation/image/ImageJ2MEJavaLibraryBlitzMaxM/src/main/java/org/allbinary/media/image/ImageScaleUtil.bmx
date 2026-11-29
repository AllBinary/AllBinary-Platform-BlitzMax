' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image ImageCache Exception

Type ImageScaleUtil Extends JObject
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
        Return Self
    End Method
    

    Method createImage2:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int)
        Return Self.createImage3(imageCache_l, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, True)
    End Method
    

    Method createImage3:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int, mutable:Int)
        Return originalImage
    End Method
End Type

Type ImageScaleUtil_S
    Global jinst:ImageScaleUtil_S
    Field instance:ImageScaleUtil

    Function jc:ImageScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageScaleUtil.jinit_ImageScaleUtil()
    End Method
    

    Function getInstance:ImageScaleUtil()
        Return ImageScaleUtil_S.jc().instance
    End Function
End Type

