' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil ImageCopyUtil Features BasicColor MicroemuSwtImmutableImage MicroemuSwtMutableImage SwtImageData Image OpenGLFeatureFactory OpenGLESImage SwtOpenGLESImageBridge ModifierOpenGLESImageProcessor CommonStrings PreLogUtil Exception

Type ImageModifierUtil Extends JObject
    Field logUtil_t:LogUtil
    Field imageCopyUtil_ImageModifierUtil_t:ImageCopyUtil
    Field features_ImageModifierUtil_t:Features

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageModifierUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.imageCopyUtil_ImageModifierUtil_t = ImageCopyUtil_S.getInstance()
        Self.features_ImageModifierUtil_t = Features_S.getInstance()
    End Method

    Method jinit_ImageModifierUtil:ImageModifierUtil()
        Self.jfields_ImageModifierUtil()
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
    End Method
    

    Method setColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        Local newBufferedImage:SwtImage
        If image_l.isMutable() Then
            Local swtImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        Else
            Local swtImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        End If
        Local r:Int = basicColor_l.red
        Local g:Int = basicColor_l.green
        Local b:Int = basicColor_l.blue
        Local width:Int = image_l.getWidth()
        Local height:Int = image_l.getHeight()
        Local imageData_l:SwtImageData = SwtImageData(newBufferedImage.getImageData())
        If imageData_l.depth = 24 Then
            Local rx:Int = 0
            Local gx:Int = 0
            Local bx:Int = 0
            Local index3:Int = 0
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < width
                If 1 Then
                    Local index2:Int = 0
                    #jl2
                    While index2 < height
                    index3 = (index2 * imageData_l.bytesPerLine) + (index * 4)
                    rx = (imageData_l.data[index3] & $FF) Shl 16
                    gx = (imageData_l.data[index3 + 1] & $FF) Shl 8
                    bx = (imageData_l.data[index3 + 2] & $FF)
                    If ((rx <> 0) Or (gx <> 0)) Or (bx <> 0) Then
                        imageData_l.data[index3] = JR.toByte(Int(r))
                        imageData_l.data[index3 + 1] = JR.toByte(Int(g))
                        imageData_l.data[index3 + 2] = JR.toByte(Int(b))
                    End If
                        index2 :+ 1
                    Wend
                End If
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method changeColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        If Self.features_ImageModifierUtil_t.isFeature(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            If image_l.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = OpenGLESImage(SwtOpenGLESImageBridge_S.getOpenGLESImage(image_l))
                openGLESImage_l.imageProcessor = ModifierOpenGLESImageProcessor_S.getInstance()
                openGLESImage_l.openGLESImageProperties_t.redf = basicColor_l.getRedComponent()
                openGLESImage_l.openGLESImageProperties_t.greenf = basicColor_l.getGreenComponent()
                openGLESImage_l.openGLESImageProperties_t.bluef = basicColor_l.getBlueComponent()
                Return
            End If
        End If
        Local newBufferedImage:SwtImage
        If image_l.isMutable() Then
            Local swtImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        Else
            Local swtImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        End If
        Local MAX:Float = 255.0:Float
        Local r:Float = (Float(basicColor_l.red)) / MAX
        Local g:Float = (Float(basicColor_l.green)) / MAX
        Local b:Float = (Float(basicColor_l.blue)) / MAX
        Local rx:Int = 0
        Local gx:Int = 0
        Local bx:Int = 0
        Local imageData_l:SwtImageData = SwtImageData(newBufferedImage.getImageData())
        If imageData_l.depth = 24 Then
            Local size:Int = imageData_l.data.Length
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                rx = (imageData_l.data[index] & $FF) Shl 16
                gx = (imageData_l.data[index + 1] & $FF) Shl 8
                bx = (imageData_l.data[index + 2] & $FF)
                rx = JR.d2i((rx * r))
                gx = JR.d2i((gx * g))
                bx = JR.d2i((bx * b))
                imageData_l.data[index] = JR.toByte(Int(rx))
                imageData_l.data[index + 1] = JR.toByte(Int(gx))
                imageData_l.data[index + 2] = JR.toByte(Int(bx))
                    index :+ 4
                Wend
            End If
        End If
    End Method
    

    Method setAlpha(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, alphaInt:Int)
        If Self.features_ImageModifierUtil_t.isFeature(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            If image_l.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = OpenGLESImage(SwtOpenGLESImageBridge_S.getOpenGLESImage(image_l))
                openGLESImage_l.imageProcessor = ModifierOpenGLESImageProcessor_S.getInstance()
                openGLESImage_l.openGLESImageProperties_t.alphaf = (Float(alphaInt)) / 255.0:Float
                Return
            End If
        End If
        Self.setAlphaSWT(image_l, alphaInt)
    End Method
    

    Method setAlphaSWT(image_l:Image, alphaInt:Int)
        Local alpha:Int = JR.toByte(Int(alphaInt))
        Local newBufferedImage:SwtImage
        If image_l.isMutable() Then
            Local swtImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        Else
            Local swtImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(image_l)
            newBufferedImage = Image(swtImage.getImage())
        End If
        newBufferedImage.getImageData().alpha = alpha
    End Method
    

    Method getImageArray:Image[](originalImageArray:Image[])
        Try
            Local newImageArray:Image[] = New Image[originalImageArray.Length]
            Local size:Int = newImageArray.Length
            Local originalImage:Image
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < size
                originalImage = originalImageArray[index]
                Local image_l:Image = Self.imageCopyUtil_ImageModifierUtil_t.createImage(originalImage)
                newImageArray[index] = image_l
                    index :+ 1
                Wend
            End If
            Return newImageArray
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, "getImageArray", e)
            Return originalImageArray
        End Try
        Return Null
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

