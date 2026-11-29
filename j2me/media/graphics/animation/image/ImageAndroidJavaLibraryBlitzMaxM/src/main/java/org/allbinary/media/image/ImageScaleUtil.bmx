' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings Anchor BasicArrayListD BasicArrayList Image ImageCache Exception MicroemuAndroidImageInterface Bitmap JFloat NullImage Matrix Canvas

Type ImageScaleUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageScaleUtil_t:CommonStrings
    Field anchor_ImageScaleUtil:Int
    Field imageBasicArrayList_ImageScaleUtil:BasicArrayList
    Field scaledImageBasicArrayList_ImageScaleUtil:BasicArrayList
    Field scaleXBasicArrayList_ImageScaleUtil:BasicArrayList
    Field scaleYBasicArrayList_ImageScaleUtil:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageScaleUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageScaleUtil_t = CommonStrings_S.getInstance()
        Self.anchor_ImageScaleUtil = Anchor_S.jc().TOP_LEFT
        Self.imageBasicArrayList_ImageScaleUtil = New BasicArrayListD.jinit_BasicArrayListD()
        Self.scaledImageBasicArrayList_ImageScaleUtil = New BasicArrayListD.jinit_BasicArrayListD()
        Self.scaleXBasicArrayList_ImageScaleUtil = New BasicArrayListD.jinit_BasicArrayListD()
        Self.scaleYBasicArrayList_ImageScaleUtil = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
        Self.jfields_ImageScaleUtil()
        Return Self
    End Method
    

    Method createImage2:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int)
        Return Self.createImage3(imageCache_l, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, True)
    End Method
    

    Method createImage3:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int, mutable:Int)
        Local scaleX:Float = scaleNominatorX / scaleDenominatorX
        Local scaleY:Float = scaleNominatorY / scaleDenominatorY
        Return Self.createImage(imageCache_l, originalImage, scaleX, scaleY, cached)
    End Method
    

    Method createImage:Image(imageCache_l:ImageCache, originalImage:Image, scaleX:Float, scaleY:Float, cached:Int)
        Local originalAndroidImage:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(originalImage)
        Local originalBitmap:Bitmap = originalAndroidImage.getBitmap()
        Local width:Int = JR.d2i((Float(originalBitmap.getWidth()) * scaleX))
        Local height:Int = JR.d2i((Float(originalBitmap.getHeight()) * scaleY))
        Local index:Int = Self.imageBasicArrayList_ImageScaleUtil.indexOf(originalImage)
        Local alreadyAvailable:Int = False
        If index >= 0 Then
            Local scaleX2Float:JFloat = JFloat(Self.scaleXBasicArrayList_ImageScaleUtil.get(index))
            Local scaleX2:Float = scaleX2Float.floatValue()
            Local scaleY2Float:JFloat = JFloat(Self.scaleYBasicArrayList_ImageScaleUtil.get(index))
            Local scaleY2:Float = scaleY2Float.floatValue()
            If (scaleX2 = scaleX) And (scaleY2 = scaleY) Then
                alreadyAvailable = True
            End If
        End If
        If alreadyAvailable Then
            Return Image(Self.scaledImageBasicArrayList_ImageScaleUtil.get(index))
        Else
            Local scaledImage:Image = Self.getScaledImage(imageCache_l, originalImage, scaleX, scaleY, width, height, cached)
            Self.imageBasicArrayList_ImageScaleUtil.add(originalImage)
            Self.scaledImageBasicArrayList_ImageScaleUtil.add(scaledImage)
            Self.scaleXBasicArrayList_ImageScaleUtil.add(scaleX)
            Self.scaleYBasicArrayList_ImageScaleUtil.add(scaleY)
            Return scaledImage
        End If
        Return Null
    End Method
    

    Method getScaledImage:Image(imageCache_l:ImageCache, originalImage:Image, scaleX:Float, scaleY:Float, width:Int, height:Int, cached:Int)
        Local image_l:Image = NullImage_S.jc().NULL_IMAGE
        If cached Then
            image_l = imageCache_l.get(JR.className(Self), width, height)
        Else
            image_l = imageCache_l.get(Self.commonStrings_ImageScaleUtil_t.CREATE_IMAGE, width, height)
        End If
        If image_l.isMutable() Then
            Local matrix_l:Matrix = New Matrix.jinit_Matrix()
            Self.scale(image_l, matrix_l, scaleX, scaleY)
            image_l.getGraphics().drawImage(originalImage, 0, 0, Self.anchor_ImageScaleUtil)
            Return image_l
        Else
            Throw New Exception.jinit_Exception("Not Mutable")
        End If
        Return Null
    End Method
    

    Method scale(image_l:Image, matrix_l:Matrix, scaleX:Float, scaleY:Float)
        matrix_l.setScale(scaleX, scaleY)
        Local canvas_l:Canvas = (MicroemuAndroidImageInterface(image_l)).getCanvas()
        canvas_l.concat(matrix_l)
    End Method
End Type

Type ImageScaleUtil_S
    Global jinst:ImageScaleUtil_S
    Field instance:ImageScaleUtil

    Function jc:ImageScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageScaleUtil.jinit_ImageScaleUtil()
    End Method
    

    Function getInstance:ImageScaleUtil()
        Return ImageScaleUtil_S.jc().instance
    End Function
End Type

