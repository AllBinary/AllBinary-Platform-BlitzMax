' Generated Code Do Not Modify
' package org.allbinary.image
' juses GameFeatureImageCacheFactory Image Graphics Animation Exception

Type AnimationFrameToImageUtil Extends JObject

    Method jinit_AnimationFrameToImageUtil:AnimationFrameToImageUtil()
        Return Self
    End Method
    

    Method getInstanceTranslate:Image(width:Int, height:Int, animationInterface:Animation)
        Local image_l:Image = GameFeatureImageCacheFactory_S.getInstance().get(JR.className(AnimationFrameToImageUtil_S.jc().instance), ((width * 3) Sar 1), ((height * 3) Sar 1))
        Local graphics_l:Graphics = image_l.getGraphics()
        Local tranlateX:Int = (width Sar 2)
        Local tranlateY:Int = (height Sar 2)
        graphics_l.translate(tranlateX, tranlateY)
        animationInterface.paintXY(graphics_l, 0, 0)
        graphics_l.translate(-tranlateX, -tranlateY)
        Return image_l
    End Method
    

    Method getInstanceWH:Image(width:Int, height:Int, animationInterface:Animation)
        Local image_l:Image = GameFeatureImageCacheFactory_S.getInstance().get(JR.className(AnimationFrameToImageUtil_S.jc().instance), width, height)
        Local graphics_l:Graphics = image_l.getGraphics()
        animationInterface.paintXY(graphics_l, 0, 0)
        Return image_l
    End Method
End Type

Type AnimationFrameToImageUtil_S
    Global jinst:AnimationFrameToImageUtil_S
    Field instance:AnimationFrameToImageUtil

    Function jc:AnimationFrameToImageUtil_S()
        If jinst = Null Then
            jinst = New AnimationFrameToImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnimationFrameToImageUtil.jinit_AnimationFrameToImageUtil()
    End Method
    

    Function getInstance:AnimationFrameToImageUtil()
        Return AnimationFrameToImageUtil_S.jc().instance
    End Function
End Type

