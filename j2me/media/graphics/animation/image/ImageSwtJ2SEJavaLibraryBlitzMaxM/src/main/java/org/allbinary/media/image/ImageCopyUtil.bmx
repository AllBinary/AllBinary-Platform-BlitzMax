' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings GameFeatureFactory Features OpenGLFeatureFactory OpenGLUtil OpenGLESImageExclusionUtil Image SwtOpenGLESImageBridge Exception OpenGLESImage MicroemuSwtImmutableImage MicroemuSwtMutableImage MicroemuSwtDeviceComponent MicroemuPostLoadSwtImmutableImageProcessor SwtImageData MicroemuPostLoadSwtMutableImageProcessor DisplayInfoSingleton OpenGLESImageProperties OpenGLESDeviceImageTranslate

Type ImageCopyUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageCopyUtil_t:CommonStrings
    Field gameFeatureFactory_ImageCopyUtil_t:GameFeatureFactory
    Field features_ImageCopyUtil_t:Features
    Field openGLFeatureFactory_ImageCopyUtil_t:OpenGLFeatureFactory
    Field openGLUtil_ImageCopyUtil_t:OpenGLUtil
    Field openGLESImageExclusionUtil_ImageCopyUtil_t:OpenGLESImageExclusionUtil
    Field NO_COPY_ImageCopyUtil:String
    Field UNABLE_ImageCopyUtil:String
    Field INFORMATION_ImageCopyUtil:String
    Field LEADERBOARD_ImageCopyUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCopyUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageCopyUtil_t = CommonStrings_S.getInstance()
        Self.gameFeatureFactory_ImageCopyUtil_t = GameFeatureFactory_S.getInstance()
        Self.features_ImageCopyUtil_t = Features_S.getInstance()
        Self.openGLFeatureFactory_ImageCopyUtil_t = OpenGLFeatureFactory_S.getInstance()
        Self.openGLUtil_ImageCopyUtil_t = OpenGLUtil_S.getInstance()
        Self.openGLESImageExclusionUtil_ImageCopyUtil_t = OpenGLESImageExclusionUtil_S.getInstance()
        Self.NO_COPY_ImageCopyUtil = "SWT should not copy images after initial loading as the alpha is not honored"
        Self.UNABLE_ImageCopyUtil = "Unable to scale image without dimensions"
        Self.INFORMATION_ImageCopyUtil = "about_"
        Self.LEADERBOARD_ImageCopyUtil = "leaderboard"
    End Method
    

    Method jinit_ImageCopyUtil:ImageCopyUtil()
        Self.jfields_ImageCopyUtil()
        Return Self
    End Method
    

    Method createImageForRotation:Image(originalImage:Image)
        If Self.features_ImageCopyUtil_t.isFeature(Self.openGLFeatureFactory_ImageCopyUtil_t.OPENGL) Then
            Local image_l:Image = originalImage
            image_l = SwtOpenGLESImageBridge_S.addImage(Self.openGLUtil_ImageCopyUtil_t, image_l)
            Return image_l
        Else
            Return Self.createImage(originalImage)
        End If
        Return Null
    End Method
    

    Method createImage:Image(originalImage:Image)
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t)
            Return originalImage
        End If
        Local originalImage2:Image = originalImage
        If Self.features_ImageCopyUtil_t.isFeature(Self.openGLFeatureFactory_ImageCopyUtil_t.OPENGL) Then
            If originalImage.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = SwtOpenGLESImageBridge_S.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge_S.getBitmapImage(openGLESImage_l)
            End If
        End If
        Local image_l:Image = Null
        If originalImage2.isMutable() Then
            Local originalMutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(originalImage2)
            image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent_S.createImage(originalMutableImage.image_t.getImageData()))
        Else
            Local originalImmutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(originalImage2)
            image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent_S.createImage(originalImmutableImage.image_t.getImageData()))
        End If
        image_l = SwtOpenGLESImageBridge_S.addImage(Self.openGLUtil_ImageCopyUtil_t, image_l)
        Return image_l
    End Method
    

    Method createImageWH:Image(originalImage:Image, width:Int, height:Int, mutable:Int)
        Local originalImage2:Image = originalImage
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t)
            Return originalImage
        End If
        If Self.features_ImageCopyUtil_t.isFeature(Self.openGLFeatureFactory_ImageCopyUtil_t.OPENGL) Then
            If SwtOpenGLESImageBridge_S.isCustomScaling(Self.openGLESImageExclusionUtil_ImageCopyUtil_t, originalImage) Then
                Return Self.createImage2(originalImage, width, height, mutable)
            End If
            If originalImage.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = SwtOpenGLESImageBridge_S.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge_S.getBitmapImage(openGLESImage_l)
            End If
        End If
        Local image_l:Image = Null
        If originalImage2.isMutable() And mutable Then
            Local originalMutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(originalImage2)
            If originalMutableImage.getImage() <> Null Then
                Local imageData2:SwtImageData = SwtImageData(originalMutableImage.image_t.getImageData())
                Local imageData_l:SwtImageData = imageData2.scaledTo(width, height)
                image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent_S.createImage(imageData_l))
            Else
                Local jhaN86193:String = originalMutableImage.getName(); image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(jhaN86193, New MicroemuPostLoadSwtMutableImageProcessor.jinit_MicroemuPostLoadSwtMutableImageProcessor(originalMutableImage))
            End If
        Else
            Local originalImmutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(originalImage2)
            If originalImmutableImage.getImage() <> Null Then
                Local imageData2:SwtImageData = SwtImageData(originalImmutableImage.image_t.getImageData())
                If (width > 0) And (height > 0) Then
                    Local imageData_l:SwtImageData = imageData2.scaledTo(width, height)
                    Local jhaN86015:String = originalImage.getName(); image_l = New MicroemuSwtImmutableImage.jinit_MicroemuSwtImmutableImage(jhaN86015, MicroemuSwtDeviceComponent_S.createImage(imageData_l))
                Else
                    Self.logUtil_t.putF(Self.UNABLE_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t)
                    Local jhaN85868:String = originalImmutableImage.getName(); image_l = New MicroemuSwtImmutableImage.jinit_MicroemuSwtImmutableImage(jhaN85868, New MicroemuPostLoadSwtImmutableImageProcessor.jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage))
                End If
            Else
                Local jhaN85629:String = originalImmutableImage.getName(); image_l = New MicroemuSwtImmutableImage.jinit_MicroemuSwtImmutableImage(jhaN85629, New MicroemuPostLoadSwtImmutableImageProcessor.jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage))
            End If
        End If
        image_l = SwtOpenGLESImageBridge_S.addImage(Self.openGLUtil_ImageCopyUtil_t, image_l)
        Return image_l
    End Method
    

    Method createImage2:Image(originalImage:Image, width:Int, height:Int, mutable:Int)
        Local originalImage2:Image = originalImage
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t)
            Return originalImage
        End If
        Local image_l:Image = Null
        If Self.features_ImageCopyUtil_t.isFeature(Self.openGLFeatureFactory_ImageCopyUtil_t.OPENGL) Then
            Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
            If originalImage.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = SwtOpenGLESImageBridge_S.getOpenGLESImage(originalImage)
                Local openGLESImageProperties_l:OpenGLESImageProperties = openGLESImage_l.openGLESImageProperties_t
                Local openGLWidth:Int = openGLESImage_l.openGLBitmap.getWidth()
                Local openGLHeight:Int = openGLESImage_l.openGLBitmap.getHeight()
                openGLESImageProperties_l.scaleX2 = ((Float(width)) / Float(openGLWidth))
                openGLESImageProperties_l.scaleX = openGLESImageProperties_l.scaleX2
                openGLESImageProperties_l.scaleY2 = ((Float(height)) / Float(openGLHeight))
                openGLESImageProperties_l.scaleY = openGLESImageProperties_l.scaleY2
                openGLESImageProperties_l.scaleX = openGLESImageProperties_l.scaleX * 0.75:Float
                openGLESImageProperties_l.scaleY = openGLESImageProperties_l.scaleY * 0.75:Float
                If (originalImage.getHeight() Mod 2) <> 0 Then
                    openGLESImageProperties_l.scaleX2 :+ 1.0:Float / Float(openGLWidth)
                    openGLESImageProperties_l.scaleY2 :+ 1.0:Float / Float(openGLHeight)
                End If
                image_l = SwtOpenGLESImageBridge_S.asImage(openGLESImage_l)
            Else
                image_l = originalImage
                Local openGLESImage_l:OpenGLESImage = SwtOpenGLESImageBridge_S.getOpenGLESImage(SwtOpenGLESImageBridge_S.addImage(Self.openGLUtil_ImageCopyUtil_t, image_l))
                Local openGLESImageProperties_l:OpenGLESImageProperties = openGLESImage_l.openGLESImageProperties_t
                openGLESImageProperties_l.scaleX2 = ((Float(width)) / Float(openGLESImage_l.getWidth()))
                openGLESImageProperties_l.scaleX = openGLESImageProperties_l.scaleX2
                openGLESImageProperties_l.scaleY2 = ((Float(height)) / Float(openGLESImage_l.getHeight()))
                openGLESImageProperties_l.scaleY = openGLESImageProperties_l.scaleY2
                If (image_l.getName()).StartsWith(Self.INFORMATION_ImageCopyUtil) Then
                    openGLESImage_l.openGLESImageTranslate_t = New OpenGLESDeviceImageTranslate.jinit_OpenGLESDeviceImageTranslate()
                    Local openGLESDeviceImageTranslate_l:OpenGLESDeviceImageTranslate = OpenGLESDeviceImageTranslate(openGLESImage_l.openGLESImageTranslate_t)
                    openGLESDeviceImageTranslate_l.translateX = (Float(displayInfoSingleton_l.getLastWidth()) / 1.4:Float) / openGLESImageProperties_l.scaleX
                    openGLESDeviceImageTranslate_l.translateY = Float((displayInfoSingleton_l.getLastHeight() / 4)) / openGLESImageProperties_l.scaleY
                    openGLESImageProperties_l.scaleX = openGLESImageProperties_l.scaleX * 0.25:Float
                    openGLESImageProperties_l.scaleY = openGLESImageProperties_l.scaleY * 0.25:Float
                Else
                    openGLESImageProperties_l.scaleX = openGLESImageProperties_l.scaleX * 0.75:Float
                    openGLESImageProperties_l.scaleY = openGLESImageProperties_l.scaleY * 0.75:Float
                    If (image_l.getName()).StartsWith(Self.LEADERBOARD_ImageCopyUtil) Then
                        openGLESImage_l.openGLESImageTranslate_t = New OpenGLESDeviceImageTranslate.jinit_OpenGLESDeviceImageTranslate()
                        Local openGLESDeviceImageTranslate_l:OpenGLESDeviceImageTranslate = OpenGLESDeviceImageTranslate(openGLESImage_l.openGLESImageTranslate_t)
                        openGLESDeviceImageTranslate_l.translateX = Float((-displayInfoSingleton_l.getLastWidth() / 40)) / openGLESImageProperties_l.scaleX
                    End If
                    If (image_l.getName()).StartsWith(Self.LEADERBOARD_ImageCopyUtil) Then
                    Else
                        openGLESImageProperties_l.scaleX = 1.0:Float
                        openGLESImageProperties_l.scaleY = 1.0:Float
                    End If
                End If
                image_l = SwtOpenGLESImageBridge_S.asImage(openGLESImage_l)
            End If
        Else
            If originalImage2.isMutable() And mutable Then
                Local originalMutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(originalImage2)
                If originalMutableImage.getImage() <> Null Then
                    Local imageData2:SwtImageData = SwtImageData(originalMutableImage.image_t.getImageData())
                    Local imageData_l:SwtImageData = imageData2.scaledTo(width, height)
                    image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent_S.createImage(imageData_l))
                Else
                    Local jhaN87483:String = originalMutableImage.getName(); image_l = New MicroemuSwtMutableImage.jinit_MicroemuSwtMutableImage(jhaN87483, New MicroemuPostLoadSwtMutableImageProcessor.jinit_MicroemuPostLoadSwtMutableImageProcessor(originalMutableImage))
                End If
            Else
                Local originalImmutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(originalImage2)
                If originalImmutableImage.getImage() <> Null Then
                    Local imageData2:SwtImageData = SwtImageData(originalImmutableImage.image_t.getImageData())
                    Local imageData_l:SwtImageData = imageData2.scaledTo(width, height)
                    Local jhaN87312:String = originalImage.getName(); image_l = New MicroemuSwtImmutableImage.jinit_MicroemuSwtImmutableImage(jhaN87312, MicroemuSwtDeviceComponent_S.createImage(imageData_l))
                Else
                    Local jhaN87103:String = originalImmutableImage.getName(); image_l = New MicroemuSwtImmutableImage.jinit_MicroemuSwtImmutableImage(jhaN87103, New MicroemuPostLoadSwtImmutableImageProcessor.jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage))
                End If
            End If
            image_l = SwtOpenGLESImageBridge_S.addImage(Self.openGLUtil_ImageCopyUtil_t, image_l)
        End If
        Return image_l
    End Method
    

    Method createImageScale:Image(originalImage:Image, canvasScale:Float, resize:Int)
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t)
            Return originalImage
        End If
        Local newWidth:Int = JR.d2i((Float(originalImage.getWidth()) * canvasScale))
        Local newHeight:Int = JR.d2i((Float(originalImage.getHeight()) * canvasScale))
        If resize Then
            If newWidth < newHeight Then
                newWidth = newHeight
            End If
            If newHeight < newWidth Then
                newHeight = newWidth
            End If
        End If
        Local image_l:Image = Self.createImageWH(originalImage, newWidth, newHeight, True)
        If image_l.isMutable() Then
            Local originalImageData:SwtImageData = SwtImageData((SwtImage(originalImage.getImage())).getImageData())
            Local mutableImage2:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            Local halfWidthDelta:Int = (newWidth - originalImage.getWidth()) / 2
            Local halfHeightDelta:Int = (newHeight - originalImage.getHeight()) / 2
            Local originalPixelArray:Int[] = New Int[originalImage.getWidth() * originalImage.getHeight()]
            Local newPixelArray:Int[] = New Int[image_l.getWidth() * image_l.getHeight()]
            Local width:Int = originalImage.getWidth()
            Local height:Int = originalImage.getHeight()
            If 1 Then
                Local i:Int = 0
                #jl4
                While i < height
                originalImageData.getPixels_iiiaii(0, i, width, originalPixelArray, (i * width))
                    i :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = halfWidthDelta
                #jl5
                While index < width
                If 1 Then
                    Local index2:Int = halfHeightDelta
                    #jl6
                    While index2 < height
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)]
                        index2 :+ 1
                    Wend
                End If
                    index :+ 1
                Wend
            End If
            (SwtImage(mutableImage2.getImage())).getImageData().setPixels(0, 0, image_l.getWidth(), newPixelArray, 0)
            Return image_l
        Else
            Local originalImmutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(image_l)
            Local originalImageData:SwtImageData = SwtImageData((SwtImage(originalImage.getImage())).getImageData())
            Local halfWidthDelta:Int = (newWidth - originalImage.getWidth()) / 2
            Local halfHeightDelta:Int = (newHeight - originalImage.getHeight()) / 2
            Local originalPixelArray:Int[] = New Int[originalImage.getWidth() * originalImage.getHeight()]
            Local newPixelArray:Int[] = New Int[image_l.getWidth() * image_l.getHeight()]
            Local width:Int = originalImage.getWidth()
            Local height:Int = originalImage.getHeight()
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < height
                originalImageData.getPixels_iiiaii(0, i, width, originalPixelArray, (i * width))
                    i :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = halfWidthDelta
                #jl2
                While index < width
                If 1 Then
                    Local index2:Int = halfHeightDelta
                    #jl3
                    While index2 < height
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)]
                        index2 :+ 1
                    Wend
                End If
                    index :+ 1
                Wend
            End If
            (SwtImage(originalImmutableImage.getImage())).getImageData().setPixels(0, 0, image_l.getWidth(), newPixelArray, 0)
            Return image_l
        End If
        Return Null
    End Method
End Type

Type ImageCopyUtil_S
    Global jinst:ImageCopyUtil_S
    Field instance:ImageCopyUtil

    Function jc:ImageCopyUtil_S()
        If jinst = Null Then
            jinst = New ImageCopyUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageCopyUtil.jinit_ImageCopyUtil()
    End Method
    

    Function getInstance:ImageCopyUtil()
        Return ImageCopyUtil_S.jc().instance
    End Function
End Type

