' Generated Code Do Not Modify
' package org.allbinary.image
' juses GameFeatureImageCacheFactory Image Graphics PaintableInterface Exception

Type PaintableToImageUtil Extends JObject

    Method jinit_PaintableToImageUtil:PaintableToImageUtil()
        Return Self
    End Method
End Type

Type PaintableToImageUtil_S
    Global jinst:PaintableToImageUtil_S
    Field instance:PaintableToImageUtil

    Function jc:PaintableToImageUtil_S()
        If jinst = Null Then
            jinst = New PaintableToImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaintableToImageUtil.jinit_PaintableToImageUtil()
    End Method
    

    Function getImage:Image(paintableInterface_l:PaintableInterface, width:Int, height:Int)
        Local image_l:Image = GameFeatureImageCacheFactory_S.getInstance().get(JR.className(PaintableToImageUtil_S.jc().instance), width, height)
        Local graphics_l:Graphics = image_l.getGraphics()
        paintableInterface_l.paint(graphics_l)
        Return image_l
    End Function
End Type

