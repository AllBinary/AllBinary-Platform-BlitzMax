' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image ImageScaleUtil GameFeatureImageCacheFactory Exception

Type ImageJ2MEScaleUtil Extends JObject
    

    Method jinit_ImageJ2MEScaleUtil:ImageJ2MEScaleUtil()
        Return Self
    End Method
    

    Method scaleArray:Image[](images:Image[], width:Int, height:Int)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < images.Length
            Local image_l:Image = images[index]
            images[index] = ImageScaleUtil_S.getInstance().createImage2(GameFeatureImageCacheFactory_S.getInstance(), image_l, Float(width) / 2.0:Float, Float(image_l.getWidth()), Float(height), Float(image_l.getHeight()), False)
                index :+ 1
            Wend
        End If
        Return images
    End Method
    

    Method scale:Image(image_l:Image, width:Int, height:Int)
        Return ImageScaleUtil_S.getInstance().createImage2(GameFeatureImageCacheFactory_S.getInstance(), image_l, Float(width), Float(image_l.getWidth()), Float(height), Float(image_l.getHeight()), False)
    End Method
End Type

Type ImageJ2MEScaleUtil_S
    Global jinst:ImageJ2MEScaleUtil_S
    Field instance:ImageJ2MEScaleUtil

    Function jc:ImageJ2MEScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageJ2MEScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageJ2MEScaleUtil.jinit_ImageJ2MEScaleUtil()
    End Method
    

    Function getInstance:ImageJ2MEScaleUtil()
        Return ImageJ2MEScaleUtil_S.jc().instance
    End Function
End Type

