' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings MicroemuResourceCallbackStrings Image BasicColor MicroemuPlaynImage CanvasImage Canvas Callback StringMaker Throwable Graphics Anchor Exception

Type ImageModifierUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageModifierUtil_t:CommonStrings
    Field resourceCallbackStrings_ImageModifierUtil_t:MicroemuResourceCallbackStrings
    Field alphaArray_ImageModifierUtil:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageModifierUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageModifierUtil_t = CommonStrings_S.getInstance()
        Self.resourceCallbackStrings_ImageModifierUtil_t = MicroemuResourceCallbackStrings_S.getInstance()
    End Method

    Method jinit_ImageModifierUtil:ImageModifierUtil()
        Self.jfields_ImageModifierUtil()
        Return Self
    End Method
    

    Method setColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
    End Method
    

    Method changeColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
    End Method
    

    Method setAlpha(originalImage:Image, image_l:Image, imageIndex:Int, alpha:Int)
        Local alphaF:Float = Float(alpha)
        Local alphaFloat:Float = alphaF / 255.0:Float
        Self.setAlphaF(originalImage, image_l, imageIndex, alphaFloat)
    End Method
    

    Method setAlphaF(originalImage:Image, image_l:Image, imageIndex:Int, alpha:Float)
        If Self.alphaArray_ImageModifierUtil[imageIndex] Then
            Self.alphaArray_ImageModifierUtil[imageIndex] = False
            Self.setAlpha2(originalImage, image_l, imageIndex, alpha)
        End If
    End Method
    

    Method setAlpha2(originalImage:Image, image_l:Image, imageIndex:Int, alpha:Float)
        Local htmlImage:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        Local canvasImage_l:CanvasImage = CanvasImage(htmlImage.getImage())
        Local originalPlaynImage:Image = Image((MicroemuPlaynImage(originalImage)).getImage())
        Local canvas_l:Canvas = canvasImage_l.canvas()
        canvas_l.clear()
        canvas_l.setAlpha(alpha)
        canvas_l.drawImage(originalPlaynImage, 0, 0)
    End Method
    

    Method setAlpha3(image_l:Image, alpha:Float)
        Local alphaF:Float = alpha
        Local alphaFloat:Float = alphaF / 255.0:Float
        Local htmlImage:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        Local canvasImage_l:CanvasImage = CanvasImage(htmlImage.getImage())
        Local canvas_l:Canvas = canvasImage_l.canvas()
        canvas_l.setAlpha(alphaFloat)
    End Method
    

    Method getImageArray:Image[](originalImageArray:Image[])
        Local size:Int = originalImageArray.Length
        Self.alphaArray_ImageModifierUtil = New Int[size]
        Local imageArray:Image[] = New Image[size]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            imageArray[index] = originalImageArray[index]
            Self.handleImage(imageArray, index, originalImageArray[index])
                index :+ 1
            Wend
        End If
        Return imageArray
    End Method
    

    Method handleImage(imageArray:Image[], index:Int, image_l:Image)
        Local image3:Image = Image((MicroemuPlaynImage(image_l)).getImage())
        If image3 <> Null Then
            If (image3.isReady() Or ((image3.width() + image3.height()) <= 0)) Or (image_l.getName() = Self.resourceCallbackStrings_ImageModifierUtil_t.FROM_DATA) Then
                Self.copy(imageArray, index, image_l, image3)
            Else
                Local callback_l:Callback = New ImageModifierUtil_j1.jinit_ImageModifierUtil_j1(Self, image_l, imageArray, index, image3)
                image3.addCallback(callback_l)
            End If
        Else
            Self.logUtil_t.putF(Self.resourceCallbackStrings_ImageModifierUtil_t.NULL_ + JR.bstr(image_l.isMutable()), Self, Self.resourceCallbackStrings_ImageModifierUtil_t.HANDLE_IMAGE)
        End If
    End Method
    

    Method copy(imageArray:Image[], index:Int, image_l:Image, image3:Image)
        Try
            Local image2:Image = Image_S.createImageWH(image3.width(), image3.height())
            Local graphics_l:Graphics = image2.getGraphics()
            graphics_l.drawImage(image_l, 0, 0, Anchor_S.jc().TOP_LEFT)
            imageArray[index] = image2
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_ImageModifierUtil_t.EXCEPTION_LABEL + Self.resourceCallbackStrings_ImageModifierUtil_t.DONE, Self, Self.resourceCallbackStrings_ImageModifierUtil_t.HANDLE_IMAGE)
        End Try
    End Method
    

    Method reset()
        Local size:Int = Self.alphaArray_ImageModifierUtil.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Self.alphaArray_ImageModifierUtil[index] = True
                index :+ 1
            Wend
        End If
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

Type ImageModifierUtil_j1 Extends Callback
    Field jouter:ImageModifierUtil
    Field image_l:Image
    Field imageArray:Image[]
    Field index:Int
    Field image3:Image

    Method jinit_ImageModifierUtil_j1:ImageModifierUtil_j1(jouter:ImageModifierUtil, image_l:Image, imageArray:Image[], index:Int, image3:Image)
        Self.jouter = jouter
        Self.image_l = image_l
        Self.imageArray = imageArray
        Self.index = index
        Self.image3 = image3
        Self.jinit_Callback()
        Return Self
    End Method


                    Method onSuccess(resource:Object)
                        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                        logUtil_l.putF(Self.jouter.resourceCallbackStrings_ImageModifierUtil_t.DONE + Self.image_l.getName(), Self, Self.jouter.resourceCallbackStrings_ImageModifierUtil_t.HANDLE_IMAGE)
                        Self.jouter.copy(Self.imageArray, Self.index, Self.image_l, Self.image3)
                    End Method


                    Method onFailure(e:Throwable)
                        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                        logUtil_l.putF(New StringMaker.jinit_StringMaker().append(Self.jouter.commonStrings_ImageModifierUtil_t.EXCEPTION_LABEL).append(Self.jouter.resourceCallbackStrings_ImageModifierUtil_t.ERROR).append(Self.image_l.getName()).toString(), Self, Self.jouter.resourceCallbackStrings_ImageModifierUtil_t.HANDLE_IMAGE)
                    End Method
End Type

