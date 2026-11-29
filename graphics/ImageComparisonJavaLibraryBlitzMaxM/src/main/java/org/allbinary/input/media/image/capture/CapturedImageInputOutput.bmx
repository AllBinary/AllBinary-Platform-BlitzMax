' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses ImageIOInterface LogUtil CommonStrings CapturedBufferedImagesCacheSingleton AutomaticCacheInterface BufferedImageFrameCacheable JLong Exception ImageUtil StringMaker ImageOutputData LongUtil MediaDataFactory ImagePersistanceUtil BufferedImage

Type CapturedImageInputOutput Extends JObject Implements ImageIOInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CapturedImageInputOutput()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_CapturedImageInputOutput:CapturedImageInputOutput()
        Self.jfields_CapturedImageInputOutput()
        Return Self
    End Method
    

    Method save(frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local capturedBufferedImageCacheable:BufferedImageFrameCacheable = (BufferedImageFrameCacheable((AutomaticCacheInterface(CapturedBufferedImagesCacheSingleton_S.getInstance())).get(frame)))
        Self.logUtil_t.putF(("Saving: " + capturedBufferedImageCacheable.toString()), Self, commonStrings_l.SAVE)
        Self.save(capturedBufferedImageCacheable.getBufferedImage(), frame)
    End Method
    

    Method save(bufferedImage_l:BufferedImage, frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
        Local filePathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer.append(ImageOutputData_S.jc().SAVE_PATH)
        filePathStringBuffer.append(LongUtil_S.fillIn(frame.toString()))
        filePathStringBuffer.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Local filePath:String = filePathStringBuffer.toString()
        Self.logUtil_t.putF((("Image File Path: " + filePath) + imageUtil_l.toString(bufferedImage_l)), Self, commonStrings_l.SAVE)
        Local imagePersistanceUtil_l:ImagePersistanceUtil = ImagePersistanceUtil_S.getInstance()
        imagePersistanceUtil_l.saveWithImageIO(filePath, bufferedImage_l)
    End Method
End Type

Type CapturedImageInputOutput_S
    Global jinst:CapturedImageInputOutput_S

    Function jc:CapturedImageInputOutput_S()
        If jinst = Null Then
            jinst = New CapturedImageInputOutput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

