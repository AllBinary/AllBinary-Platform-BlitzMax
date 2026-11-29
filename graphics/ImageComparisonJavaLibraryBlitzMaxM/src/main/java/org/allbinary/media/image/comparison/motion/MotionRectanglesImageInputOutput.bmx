' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses ImageIOInterface LogUtil CommonStrings AllMotionRectanglesResultsCacheSingleton AutomaticCacheInterface MotionRectanglesResultsFrameCacheable MotionRectangles ConsolidatedMotionRectanglesResultsCacheSingleton ConstrainedMotionRectanglesResultsCacheSingleton JLong Exception StringMaker ImageOutputData LongUtil MediaDataFactory BufferedImageCacheable ImageComparisonResult BufferedImage BufferedImageInfoFactory BufferedImageInfo BufferedImagePoolSingleton PoolInterface Graphics BasicArrayList MotionRectangle Rectangle Color ImagePersistanceUtil

Type MotionRectanglesImageInputOutput Extends JObject Implements ImageIOInterface
    Field logUtil_t:LogUtil
    Field NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionRectanglesImageInputOutput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput = 1
    End Method
    

    Method jinit_MotionRectanglesImageInputOutput:MotionRectanglesImageInputOutput()
        Self.jfields_MotionRectanglesImageInputOutput()
        Return Self
    End Method
    

    Method save(frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local motionRectanglesResultsFrameCacheable_l:MotionRectanglesResultsFrameCacheable = MotionRectanglesResultsFrameCacheable((AutomaticCacheInterface(AllMotionRectanglesResultsCacheSingleton_S.getInstance())).get(frame))
        If motionRectanglesResultsFrameCacheable_l <> Null Then
            Local motionRectangles_l:MotionRectangles = motionRectanglesResultsFrameCacheable_l.getMotionRectangles()
            Self.save(motionRectangles_l, frame)
            motionRectanglesResultsFrameCacheable_l = MotionRectanglesResultsFrameCacheable((AutomaticCacheInterface(ConsolidatedMotionRectanglesResultsCacheSingleton_S.getInstance())).get(frame))
            motionRectangles_l = motionRectanglesResultsFrameCacheable_l.getMotionRectangles()
            Self.save(motionRectangles_l, frame)
            motionRectanglesResultsFrameCacheable_l = MotionRectanglesResultsFrameCacheable((AutomaticCacheInterface(ConstrainedMotionRectanglesResultsCacheSingleton_S.getInstance())).get(frame))
            motionRectangles_l = motionRectanglesResultsFrameCacheable_l.getMotionRectangles()
            Self.save(motionRectangles_l, frame)
        Else
            Self.logUtil_t.putF("No Motion Rectangle Results for Frame: " + JR.str(frame), Self, commonStrings_l.SAVE)
        End If
    End Method
    

    Method save(motionRectangles_l:MotionRectangles, frame:JLong)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local filePathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer.append(ImageOutputData_S.jc().SAVE_PATH)
        filePathStringBuffer.append(LongUtil_S.fillIn(frame.toString()))
        filePathStringBuffer.append("_")
        filePathStringBuffer.append(motionRectangles_l.getName())
        Local filePathStringBuffer1:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer1.append(filePathStringBuffer.toString())
        filePathStringBuffer1.append("_1")
        filePathStringBuffer1.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Local filePathStringBuffer2:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer2.append(filePathStringBuffer.toString())
        filePathStringBuffer2.append("_2")
        filePathStringBuffer2.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Local filePathStringBuffer3:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer3.append(filePathStringBuffer.toString())
        filePathStringBuffer3.append(MediaDataFactory_S.getInstance().JPG.getExtension())
        Self.logUtil_t.putF("Motion Image File Path 1: " + filePathStringBuffer1.toString(), Self, commonStrings_l.SAVE)
        Self.logUtil_t.putF("Motion Image File Path 2: " + filePathStringBuffer2.toString(), Self, commonStrings_l.SAVE)
        Self.logUtil_t.putF("Motion Image File Path 2: " + filePathStringBuffer3.toString(), Self, commonStrings_l.SAVE)
        Local bufferedImageCacheables:BufferedImageCacheable[] = New BufferedImageCacheable[Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput]
        Local imageComparisonInfo:ImageComparisonResult = motionRectangles_l.getImageComparisonResult()
        Local originalBufferedImage:BufferedImage = imageComparisonInfo.getBufferedImages()[0]
        Local bufferedImageInfo_l:BufferedImageInfo = BufferedImageInfoFactory_S.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType())
        Local poolInterface_l:PoolInterface = BufferedImagePoolSingleton_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput
            bufferedImageCacheables[index] = BufferedImageCacheable(poolInterface_l.remove(bufferedImageInfo_l))
                index :+ 1
            Wend
        End If
        bufferedImageCacheables[0].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData())
        If Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput > 1 Then
            bufferedImageCacheables[1].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData())
        End If
        Local bufferedImageGraphicsArray:Graphics[]
        bufferedImageGraphicsArray = New Graphics[Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput]
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput
            bufferedImageGraphicsArray[index] = bufferedImageCacheables[index].getBufferedImage().getGraphics()
                index :+ 1
            Wend
        End If
        Local rectangelList:BasicArrayList = motionRectangles_l.getVector()
        Local size:Int = rectangelList.size()
        If 1 Then
            Local index2:Int = 0
            #jl3
            While index2 < size
            Local motionRectangle_l:MotionRectangle = MotionRectangle(rectangelList.get(index2))
            Local rectangle_l:Rectangle = motionRectangle_l.getRectangle()
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput
                bufferedImageGraphicsArray[index].setColor(Color_S.jc().ORANGE)
                bufferedImageGraphicsArray[index].drawRect(rectangle_l.x, rectangle_l.y, rectangle_l.width, rectangle_l.height)
                    index :+ 1
                Wend
            End If
                index2 :+ 1
            Wend
        End If
        Local imagePersistanceUtil_l:ImagePersistanceUtil = ImagePersistanceUtil_S.getInstance()
        If Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput > 1 Then
            imagePersistanceUtil_l.saveWithImageIO(filePathStringBuffer1.toString(), bufferedImageCacheables[1].getBufferedImage())
        End If
        imagePersistanceUtil_l.saveWithImageIO(filePathStringBuffer2.toString(), bufferedImageCacheables[0].getBufferedImage())
        If Self.NUMBER_OF_IMAGES_MotionRectanglesImageInputOutput > 2 Then
            imagePersistanceUtil_l.saveWithImageIO(filePathStringBuffer3.toString(), bufferedImageCacheables[2].getBufferedImage())
        End If
    End Method
End Type

Type MotionRectanglesImageInputOutput_S
    Global jinst:MotionRectanglesImageInputOutput_S

    Function jc:MotionRectanglesImageInputOutput_S()
        If jinst = Null Then
            jinst = New MotionRectanglesImageInputOutput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

