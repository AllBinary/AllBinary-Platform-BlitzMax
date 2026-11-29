' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageJ2MEScaleUtil Image Exception ScaleProperties AnimationFactoryInitializationVisitor BaseImageAnimationFactory

Type AnimationFactoryImageScaleUtil Extends JObject
    Field imageScaleUtil_AnimationFactoryImageScaleUtil:ImageJ2MEScaleUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnimationFactoryImageScaleUtil()
        Self.imageScaleUtil_AnimationFactoryImageScaleUtil = ImageJ2MEScaleUtil_S.getInstance()
    End Method

    Method jinit_AnimationFactoryImageScaleUtil:AnimationFactoryImageScaleUtil()
        Self.jfields_AnimationFactoryImageScaleUtil()
        Return Self
    End Method
    

    Method createImage:Image(image_l:Image, width:Int, height:Int, scaleWidth:Int, scaleHeight:Int)
        Local scaledImage:Image
        If (scaleWidth <> 0) And (scaleHeight <> 0) Then
            Local scaleX:Float = (Float(scaleWidth)) / (Float(width))
            Local scaleY:Float = (Float(scaleHeight)) / (Float(height))
            If ((scaleX = 1.0:Float) And (scaleY = 1.0:Float)) Or ((scaleX = 0.0:Float) Or (scaleY = 0.0:Float)) Then
                scaledImage = image_l
            Else
                Local scaledWidth:Int = JR.d2i((scaleX * Float(width)))
                Local scaledHeight:Int = JR.d2i((scaleY * Float(height)))
                scaledImage = Self.imageScaleUtil_AnimationFactoryImageScaleUtil.scale(image_l, scaledWidth, scaledHeight)
            End If
        Else
            scaledImage = image_l
        End If
        Return scaledImage
    End Method
    

    Method processAdjust(baseImageAnimationFactory_l:BaseImageAnimationFactory)
        Local scaleProperties_l:ScaleProperties = baseImageAnimationFactory_l.getScalePropertiesP()
        If (scaleProperties_l.scaleWidth <> 0) And (scaleProperties_l.scaleHeight <> 0) Then
            Local animationFactoryInitializationVisitor_l:AnimationFactoryInitializationVisitor = baseImageAnimationFactory_l.getAnimationFactoryInitializationVisitorP()
            Local scaleX:Float = (Float(scaleProperties_l.scaleWidth)) / (Float(animationFactoryInitializationVisitor_l.width))
            Local scaleY:Float = (Float(scaleProperties_l.scaleHeight)) / (Float(animationFactoryInitializationVisitor_l.height))
            If ((scaleX = 1.0:Float) And (scaleY = 1.0:Float)) Or ((scaleX = 0.0:Float) Or (scaleY = 0.0:Float)) Then
            Else
                animationFactoryInitializationVisitor_l.dx = JR.d2i((Float(animationFactoryInitializationVisitor_l.originalDx) * scaleX))
                animationFactoryInitializationVisitor_l.dy = JR.d2i((Float(animationFactoryInitializationVisitor_l.originalDy) * scaleY))
            End If
        Else
        End If
    End Method
End Type

Type AnimationFactoryImageScaleUtil_S
    Global jinst:AnimationFactoryImageScaleUtil_S
    Field instance:AnimationFactoryImageScaleUtil

    Function jc:AnimationFactoryImageScaleUtil_S()
        If jinst = Null Then
            jinst = New AnimationFactoryImageScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnimationFactoryImageScaleUtil.jinit_AnimationFactoryImageScaleUtil()
    End Method
    

    Function getInstance:AnimationFactoryImageScaleUtil()
        Return AnimationFactoryImageScaleUtil_S.jc().instance
    End Function
End Type

