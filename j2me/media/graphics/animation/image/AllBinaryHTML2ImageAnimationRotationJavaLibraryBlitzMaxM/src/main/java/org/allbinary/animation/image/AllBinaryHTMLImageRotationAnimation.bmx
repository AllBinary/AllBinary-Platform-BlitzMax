' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageBaseRotationAnimation ImageRotationUtil ImageModifierUtil Image Canvas AlphaBaseProcessor ImageCopyUtil AngleInfo AnimationBehavior Exception MicroemuPlaynMutableImage ImageImpl PlayN HtmlGraphics HtmlImage BasicColor AlphaProcessor Graphics

Type AllBinaryHTMLImageRotationAnimation Extends ImageBaseRotationAnimation
    Field imageRotationUtil_AllBinaryHTMLImageRotationAnimation_t:ImageRotationUtil
    Field imageModifierUtil_AllBinaryHTMLImageRotationAnimation_t:ImageModifierUtil
    Field originalImage_AllBinaryHTMLImageRotationAnimation:Image
    Field twoImages_AllBinaryHTMLImageRotationAnimation:Image[]
    Field canvasSurfaceArray_AllBinaryHTMLImageRotationAnimation:Canvas[]
    Field imageToShow_AllBinaryHTMLImageRotationAnimation:Image
    Field bufferedImageIndex_AllBinaryHTMLImageRotationAnimation:Int
    Field alphaProcessor_AllBinaryHTMLImageRotationAnimation:AlphaBaseProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryHTMLImageRotationAnimation()
        Self.imageRotationUtil_AllBinaryHTMLImageRotationAnimation_t = ImageRotationUtil_S.getInstance()
        Self.imageModifierUtil_AllBinaryHTMLImageRotationAnimation_t = ImageModifierUtil_S.getInstanceOrCreate()
        Self.twoImages_AllBinaryHTMLImageRotationAnimation = New Image[2]
        Self.canvasSurfaceArray_AllBinaryHTMLImageRotationAnimation = New Canvas[2]
        Self.alphaProcessor_AllBinaryHTMLImageRotationAnimation = AlphaBaseProcessor_S.getInstance()
    End Method
    

    Method jinit_AllBinaryHTMLImageRotationAnimation:AllBinaryHTMLImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageBaseRotationAnimation(image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.jfields_AllBinaryHTMLImageRotationAnimation()
        Self.originalImage_AllBinaryHTMLImageRotationAnimation = originalImage
        Self.imageToShow_AllBinaryHTMLImageRotationAnimation = image_l
        Self.twoImages_AllBinaryHTMLImageRotationAnimation[0] = image_l
        Self.twoImages_AllBinaryHTMLImageRotationAnimation[1] = ImageCopyUtil_S.getInstance().createImage(image_l)
        Self.canvasSurfaceArray_AllBinaryHTMLImageRotationAnimation[0] = Self.getCanvasSurface(Self.twoImages_AllBinaryHTMLImageRotationAnimation[0])
        Self.canvasSurfaceArray_AllBinaryHTMLImageRotationAnimation[1] = Self.getCanvasSurface(Self.twoImages_AllBinaryHTMLImageRotationAnimation[1])
        Return Self
    End Method
    

    Method getCanvasSurface:Canvas(image_l:Image)
        Local htmlImage_l:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(image_l)
        Local canvasImage:ImageImpl = ImageImpl(htmlImage_l.getImage())
        Local playN_l:PlayN = PlayN_S.getInstance()
        Local htmlGraphics_l:HtmlGraphics = HtmlGraphics(playN_l.graphics())
        Local canvas_l:Canvas = htmlGraphics_l.get(HtmlImage(canvasImage))
        canvas_l.translate(Self.originalImage_AllBinaryHTMLImageRotationAnimation.getWidth() / 2, Self.originalImage_AllBinaryHTMLImageRotationAnimation.getHeight() / 2)
        Return canvas_l
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.updateImage()
        End If
    End Method
    

    Method setAlpha(alpha:Int)
        Local changed:Int = False
        If Self.alphaP <> alpha Then
            changed = True
        End If
        Super.setAlpha(alpha)
        If changed Then
            Self.alphaProcessor_AllBinaryHTMLImageRotationAnimation = AlphaProcessor_S.getInstance()
            Self.updateImage()
        End If
    End Method
    

    Method nextRotation()
        Super.nextRotation()
        Self.updateImage()
    End Method
    

    Method previousRotation()
        Super.previousRotation()
        Self.updateImage()
    End Method
    

    Method updateImage()
        Local canvasSurface:Canvas = Self.canvasSurfaceArray_AllBinaryHTMLImageRotationAnimation[Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation]
        canvasSurface.save()
        Self.imageRotationUtil_AllBinaryHTMLImageRotationAnimation_t.rotateImageCanvasSurfaceClear(Self.originalImage_AllBinaryHTMLImageRotationAnimation, Self.twoImages_AllBinaryHTMLImageRotationAnimation[Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation], canvasSurface, Self.angleInfo_t.getAngle() + 90)
        Self.alphaProcessor_AllBinaryHTMLImageRotationAnimation.setAlpha(Self.imageModifierUtil_AllBinaryHTMLImageRotationAnimation_t, Self.originalImage_AllBinaryHTMLImageRotationAnimation, Self.twoImages_AllBinaryHTMLImageRotationAnimation[Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation], Self.alphaP)
        Self.imageRotationUtil_AllBinaryHTMLImageRotationAnimation_t.drawImage(Self.originalImage_AllBinaryHTMLImageRotationAnimation, Self.imageToShow_AllBinaryHTMLImageRotationAnimation, canvasSurface)
        canvasSurface.restore()
        Self.swap()
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
        Self.updateImage()
    End Method
    

    Method swap()
        Self.imageToShow_AllBinaryHTMLImageRotationAnimation = Self.twoImages_AllBinaryHTMLImageRotationAnimation[Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation]
        If Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation = 0 Then
            Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation = 1
        Else
            Self.bufferedImageIndex_AllBinaryHTMLImageRotationAnimation = 0
        End If
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.imageToShow_AllBinaryHTMLImageRotationAnimation, x, y, Self.anchor)
    End Method
End Type

Type AllBinaryHTMLImageRotationAnimation_S
    Global jinst:AllBinaryHTMLImageRotationAnimation_S

    Function jc:AllBinaryHTMLImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryHTMLImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

