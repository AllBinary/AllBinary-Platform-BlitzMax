' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses ImageIOInterface LogUtil CommonStrings ImageComparisonResultCacheSingleton AutomaticCacheInterface ImageComparisonResultFrameCacheable ImageComparisonResult JLong Exception StringMaker ImageOutputData LongUtil MediaDataFactory ChangedPixelsUtil BufferedImageCacheable BufferedImage ImagePersistanceUtil

Type ComparisonImageInputOutput Extends JObject Implements ImageIOInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ComparisonImageInputOutput()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ComparisonImageInputOutput:ComparisonImageInputOutput()
        Self.jfields_ComparisonImageInputOutput()
        Return Self
    End Method
    

    Method save(frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        If frame > 0 Then
            Local imageComparisonResultFrameCacheable_l:ImageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable((AutomaticCacheInterface(ImageComparisonResultCacheSingleton_S.getInstance())).get(frame))
            If imageComparisonResultFrameCacheable_l <> Null Then
                Local imageComparisonResult_l:ImageComparisonResult = imageComparisonResultFrameCacheable_l.getImageComparisonResult()
                Self.save(imageComparisonResult_l, imageComparisonResultFrameCacheable_l.getFrame())
            Else
                Self.logUtil_t.putF("Comparison Results Not Available for Output: " + JR.str(frame), Self, commonStrings_l.SAVE)
            End If
        Else
            Self.logUtil_t.putF("No Comparison Results: for first frame: " + JR.str(frame), Self, commonStrings_l.SAVE)
        End If
    End Method
    

    Method save(imageComparisonResult_l:ImageComparisonResult, frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local filePathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer.append(ImageOutputData_S.jc().SAVE_PATH)
        filePathStringBuffer.append(LongUtil_S.fillIn(frame.toString()))
        filePathStringBuffer.append(ComparisonImageInputOutput_S.jc().ROOT_NAME)
        Local filePathStringBuffer1:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer1.append(filePathStringBuffer.toString())
        filePathStringBuffer1.append("_1")
        filePathStringBuffer1.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Local filePath1:String = filePathStringBuffer1.toString()
        Local filePathStringBuffer2:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer2.append(filePathStringBuffer.toString())
        filePathStringBuffer2.append("_2")
        filePathStringBuffer2.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Local filePath2:String = filePathStringBuffer2.toString()
        Local bufferedImageCacheables:BufferedImageCacheable[] = ChangedPixelsUtil_S.generateBufferedImageChacheables(imageComparisonResult_l)
        Self.logUtil_t.putF("Comparison Image File Path 1: " + filePath1, Self, commonStrings_l.SAVE)
        Self.logUtil_t.putF("Comparison Image File Path 2: " + filePath2, Self, commonStrings_l.SAVE)
        Local bufferedImageArray:BufferedImage[] = New BufferedImage[2]
        bufferedImageArray[0] = bufferedImageCacheables[0].getBufferedImage()
        bufferedImageArray[1] = bufferedImageCacheables[1].getBufferedImage()
        Local imagePersistanceUtil_l:ImagePersistanceUtil = ImagePersistanceUtil_S.getInstance()
        imagePersistanceUtil_l.saveWithImageIO(filePath1, bufferedImageArray[0])
        imagePersistanceUtil_l.saveWithImageIO(filePath2, bufferedImageArray[1])
    End Method
End Type

Type ComparisonImageInputOutput_S
    Global jinst:ComparisonImageInputOutput_S
    Field ROOT_NAME:String

    Function jc:ComparisonImageInputOutput_S()
        If jinst = Null Then
            jinst = New ComparisonImageInputOutput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ROOT_NAME = "_Changed_"
    End Method
End Type

