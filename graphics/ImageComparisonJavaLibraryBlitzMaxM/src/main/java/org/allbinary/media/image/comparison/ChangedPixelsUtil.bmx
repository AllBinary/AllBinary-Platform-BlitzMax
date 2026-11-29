' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses BufferedImageCacheable BufferedImage BufferedImageInfoFactory BufferedImageInfo BufferedImagePoolSingleton PoolInterface BasicArrayList PixelDelta JSystem ImageComparisonResult Exception

Type ChangedPixelsUtil Extends JObject
    

    Method jinit_ChangedPixelsUtil:ChangedPixelsUtil()
        Return Self
    End Method
End Type

Type ChangedPixelsUtil_S
    Global jinst:ChangedPixelsUtil_S
    Field START_X:Int
    Field START_Y:Int
    Field OFFSET:Int
    Field SCAN_SIZE:Int
    Field CLEAR_INT_ARRAY:Int[]

    Function jc:ChangedPixelsUtil_S()
        If jinst = Null Then
            jinst = New ChangedPixelsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.START_X = 0
        Self.START_Y = 0
        Self.OFFSET = 0
        Self.SCAN_SIZE = 0
        Self.CLEAR_INT_ARRAY = New Int[1800 * 1600]
    End Method
    

    Function generateBufferedImageChacheables:BufferedImageCacheable[](imageComparisonInfo:ImageComparisonResult)
        Local bufferedImageCacheables:BufferedImageCacheable[]
        Local originalBufferedImage:BufferedImage = imageComparisonInfo.getBufferedImages()[0]
        bufferedImageCacheables = New BufferedImageCacheable[2]
        Local bufferedImageInfo_l:BufferedImageInfo = BufferedImageInfoFactory_S.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType())
        Local poolInterface_l:PoolInterface = BufferedImagePoolSingleton_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageCacheables.Length
            Local bufferedImageCacheable_l:BufferedImageCacheable = BufferedImageCacheable(poolInterface_l.remove(bufferedImageInfo_l))
            bufferedImageCacheables[index] = bufferedImageCacheable_l
            bufferedImageCacheables[index].getBufferedImage().setRGB(ChangedPixelsUtil_S.jc().START_X, ChangedPixelsUtil_S.jc().START_Y, bufferedImageInfo_l.getWidth(), bufferedImageInfo_l.getHeight(), ChangedPixelsUtil_S.jc().CLEAR_INT_ARRAY, ChangedPixelsUtil_S.jc().OFFSET, ChangedPixelsUtil_S.jc().SCAN_SIZE)
                index :+ 1
            Wend
        End If
        Local vector:BasicArrayList = imageComparisonInfo.getNonMatchingPixelVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local pixelDelta_l:PixelDelta = PixelDelta(vector.get(index))
            If pixelDelta_l.getColorDelta() = Null Then
                JR.out_print("ColorDelta")
                JSystem_S.exit_(0)
            End If
            bufferedImageCacheables[0].getBufferedImage().setRGB(pixelDelta_l.getPoint().getX(), pixelDelta_l.getPoint().getY(), pixelDelta_l.getColorDelta().getRgb1())
            bufferedImageCacheables[1].getBufferedImage().setRGB(pixelDelta_l.getPoint().getX(), pixelDelta_l.getPoint().getY(), pixelDelta_l.getColorDelta().getRgb2())
                index :+ 1
            Wend
        End If
        Return bufferedImageCacheables
    End Function
End Type

