' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses GameFeatureImageCacheFactory Image Exception

Type ImageCreationUtil Extends JObject
    

    Method jinit_ImageCreationUtil:ImageCreationUtil()
        Return Self
    End Method
    

    Method createImageWH:Image(width:Int, height:Int)
        Local image_l:Image = GameFeatureImageCacheFactory_S.getInstance().get(JR.className(Self), width, height)
        Return image_l
    End Method
    

    Method createImage:Image(width:Int, height:Int, maxScaleX:Float, maxScaleY:Float)
        Local image_l:Image = GameFeatureImageCacheFactory_S.getInstance().get(JR.className(Self), JR.d2i((Float(width) * maxScaleX)) + 1, JR.d2i((Float(height) * maxScaleY)) + 1)
        Return image_l
    End Method
End Type

Type ImageCreationUtil_S
    Global jinst:ImageCreationUtil_S
    Field instance:ImageCreationUtil

    Function jc:ImageCreationUtil_S()
        If jinst = Null Then
            jinst = New ImageCreationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageCreationUtil.jinit_ImageCreationUtil()
    End Method
    

    Function getInstance:ImageCreationUtil()
        Return ImageCreationUtil_S.jc().instance
    End Function
End Type

