' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings ImageUtil GameFeatureFactory Features SwtImage SwtGC SwtImageData SwtSWT

Type ImageSwtRotationUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageSwtRotationUtil_t:CommonStrings
    Field imageUtil_ImageSwtRotationUtil_t:ImageUtil
    Field gameFeatureFactory_ImageSwtRotationUtil_t:GameFeatureFactory
    Field features_ImageSwtRotationUtil_t:Features
    Field NO_COPY_ImageSwtRotationUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageSwtRotationUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageSwtRotationUtil_t = CommonStrings_S.getInstance()
        Self.imageUtil_ImageSwtRotationUtil_t = ImageUtil_S.getInstance()
        Self.gameFeatureFactory_ImageSwtRotationUtil_t = GameFeatureFactory_S.getInstance()
        Self.features_ImageSwtRotationUtil_t = Features_S.getInstance()
        Self.NO_COPY_ImageSwtRotationUtil = "SWT should not copy images after initial loading as the alpha is not honored"
    End Method
    

    Method jinit_ImageSwtRotationUtil:ImageSwtRotationUtil()
        Self.jfields_ImageSwtRotationUtil()
        Return Self
    End Method
    

    Method getRotatedImage:SwtImage(bufferedImage:SwtImage, totalAngle:Int)
        If (Not Self.features_ImageSwtRotationUtil_t.isFeature(Self.gameFeatureFactory_ImageSwtRotationUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageSwtRotationUtil, Self, Self.commonStrings_ImageSwtRotationUtil_t.CONSTRUCTOR_t)
            Return bufferedImage
        End If
        Return bufferedImage
    End Method
    

    Method getRotatedImage2:SwtImage(bufferedImage:SwtImage, newBufferedImage:SwtImage, gc_l:SwtGC, angle:Float)
        If (Not Self.features_ImageSwtRotationUtil_t.isFeature(Self.gameFeatureFactory_ImageSwtRotationUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageSwtRotationUtil, Self, Self.commonStrings_ImageSwtRotationUtil_t.CONSTRUCTOR_t)
            Return bufferedImage
        End If
        Return bufferedImage
    End Method
    

    Method rotateImage:SwtImage(originalSwtImage:SwtImage, newSwtImage:SwtImage, gc_l:SwtGC, totalAngle:Int)
        Return Self.getRotatedImage2(originalSwtImage, newSwtImage, gc_l, totalAngle)
    End Method
    

    Method getRotatedImageSWT:SwtImage(bufferedImage:SwtImage, newSwtImage:SwtImage, gc_l:SwtGC, totalAngle:Int)
        Return Self.getRotatedImage2(bufferedImage, newSwtImage, gc_l, totalAngle)
    End Method
    

    Method getRotatedImages:SwtImage[](bufferedImage:SwtImage, numberOfFrames:Int, totalAngle:Int)
        Local bufferedImageArray:SwtImage[] = New SwtImage[numberOfFrames]
        Local angle:Int = 0
        Local size:Int = bufferedImageArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            angle = (totalAngle / JR.nzI(size)) * index
            bufferedImageArray[index] = Self.getRotatedImage(bufferedImage, angle)
                index :+ 1
            Wend
        End If
        Return bufferedImageArray
    End Method
    

    Method createSpriteImage:SwtImage(bufferedImageArray:SwtImage[])
        Local columns:Int = 9
        Local rows:Int = 0
        Local size:Int = bufferedImageArray.Length
        If size < columns Then
            columns = size
        End If
        rows = (size / JR.nzI(columns))
        If (size Mod JR.nzI(columns)) <> 0 Then
            rows :+ 1
        End If
        Local firstBufferedImage:SwtImage = bufferedImageArray[0]
        Local imageData_l:SwtImageData = firstBufferedImage.getImageData()
        Local bufferedImage:SwtImage = Self.imageUtil_ImageSwtRotationUtil_t.create(imageData_l.width * columns, imageData_l.height * rows)
        Local gc_l:SwtGC = New SwtGC.jinit_SwtGC(bufferedImage)
        gc_l.setAntialias(SwtSWT_S.jc().ON)
        gc_l.setInterpolation(SwtSWT_S.jc().HIGH)
        Local columnIndex:Int = 0
        Local rowIndex:Int = 0
        Local nextBufferedImage:SwtImage
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            If ((index / 9) <> 0) And ((index Mod 9) = 0) Then
                rowIndex :+ 1
                columnIndex = 0
            End If
            nextBufferedImage = bufferedImageArray[index]
            imageData_l = nextBufferedImage.getImageData()
            Local jhaN77932:Int = bufferedImage.getBounds().width; gc_l.drawImage(bufferedImage, 0, 0, jhaN77932, bufferedImage.getBounds().height, imageData_l.width * columnIndex, imageData_l.height * rowIndex, imageData_l.width, imageData_l.height)
            columnIndex :+ 1
                index :+ 1
            Wend
        End If
        gc_l.dispose()
        Return bufferedImage
    End Method
End Type

Type ImageSwtRotationUtil_S
    Global jinst:ImageSwtRotationUtil_S
    Field instance:ImageSwtRotationUtil

    Function jc:ImageSwtRotationUtil_S()
        If jinst = Null Then
            jinst = New ImageSwtRotationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageSwtRotationUtil.jinit_ImageSwtRotationUtil()
    End Method
    

    Function getInstance:ImageSwtRotationUtil()
        Return ImageSwtRotationUtil_S.jc().instance
    End Function
End Type

