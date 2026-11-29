' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses CacheableInterface JLong BufferedImage StringMaker

Type BufferedImageFrameCacheable Extends JObject Implements CacheableInterface
    Field frame_BufferedImageFrameCacheable:JLong
    Field bufferedImage_BufferedImageFrameCacheable_t:BufferedImage
    

    Method jinit_BufferedImageFrameCacheable:BufferedImageFrameCacheable(bufferedImage_l:BufferedImage, frame:JLong)
        Self.frame_BufferedImageFrameCacheable = frame
        Self.setBufferedImage(bufferedImage_l)
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.frame_BufferedImageFrameCacheable
    End Method
    

    Method getBufferedImage:BufferedImage()
        Return Self.bufferedImage_BufferedImageFrameCacheable_t
    End Method
    

    Method setBufferedImage(bufferedImage_l:BufferedImage)
        Self.bufferedImage_BufferedImageFrameCacheable_t = bufferedImage_l
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_BufferedImageFrameCacheable
    End Method
    

    Method setFrame(frame:JLong)
        Self.frame_BufferedImageFrameCacheable = frame
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(" Frame: ")
        stringBuffer.appendlong(Self.getFrame())
        Return stringBuffer.toString()
    End Method
End Type

Type BufferedImageFrameCacheable_S
    Global jinst:BufferedImageFrameCacheable_S

    Function jc:BufferedImageFrameCacheable_S()
        If jinst = Null Then
            jinst = New BufferedImageFrameCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

