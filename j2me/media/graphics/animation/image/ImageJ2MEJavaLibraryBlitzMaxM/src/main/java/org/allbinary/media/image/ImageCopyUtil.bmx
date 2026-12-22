' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings ImageCreationUtil Anchor GameFeatureFactory Features Image Exception Graphics

Type ImageCopyUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageCopyUtil_t:CommonStrings
    Field imageCreationUtil_ImageCopyUtil_t:ImageCreationUtil
    Field anchor_ImageCopyUtil:Int
    Field gameFeatureFactory_ImageCopyUtil_t:GameFeatureFactory
    Field features_ImageCopyUtil_t:Features
    Field NO_COPY_ImageCopyUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCopyUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageCopyUtil_t = CommonStrings_S.getInstance()
        Self.imageCreationUtil_ImageCopyUtil_t = ImageCreationUtil_S.getInstance()
        Self.anchor_ImageCopyUtil = Anchor_S.jc().TOP_LEFT
        Self.gameFeatureFactory_ImageCopyUtil_t = GameFeatureFactory_S.getInstance()
        Self.features_ImageCopyUtil_t = Features_S.getInstance()
        Self.NO_COPY_ImageCopyUtil = "J2ME does not need to copy images after initial loading"
    End Method
    

    Method jinit_ImageCopyUtil:ImageCopyUtil()
        Self.jfields_ImageCopyUtil()
        Return Self
    End Method
    

    Method createImageForRotation:Image(originalImage:Image)
        Return Self.createImage(originalImage)
    End Method
    

    Method createImage:Image(originalImage:Image)
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.put(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t, New Exception.jinit_Exception())
            Return originalImage
        End If
        Local jhaN73588:Int = originalImage.getWidth(); Local image_l:Image = Self.imageCreationUtil_ImageCopyUtil_t.createImageWH(jhaN73588, originalImage.getHeight())
        If image_l.isMutable() Then
            image_l.getGraphics().drawImage(originalImage, 0, 0, Self.anchor_ImageCopyUtil)
            Return image_l
        Else
            Throw New Exception.jinit_Exception("Not Mutable")
        End If
        Return Null
    End Method
    

    Method createImageScale:Image(originalImage:Image, canvasScale:Float, resize:Int)
        If (Not Self.features_ImageCopyUtil_t.isFeature(Self.gameFeatureFactory_ImageCopyUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.put(Self.NO_COPY_ImageCopyUtil, Self, Self.commonStrings_ImageCopyUtil_t.CONSTRUCTOR_t, New Exception.jinit_Exception())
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
        Local image_l:Image = Self.imageCreationUtil_ImageCopyUtil_t.createImageWH(newWidth, newHeight)
        If image_l.isMutable() Then
            Local halfWidthDelta:Int = (newWidth - originalImage.getWidth()) / 2
            Local halfHeightDelta:Int = (newHeight - originalImage.getHeight()) / 2
            Local graphics_l:Graphics = image_l.getGraphics()
            graphics_l.drawImage(originalImage, halfWidthDelta, halfHeightDelta, Self.anchor_ImageCopyUtil)
            Return image_l
        Else
            Throw New Exception.jinit_Exception("Not Mutable")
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

