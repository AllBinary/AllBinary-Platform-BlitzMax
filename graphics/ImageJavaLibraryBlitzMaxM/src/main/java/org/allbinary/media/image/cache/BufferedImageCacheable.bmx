' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses CacheableInterface BufferedImageInfo BufferedImage StringMaker

Type BufferedImageCacheable Extends JObject Implements CacheableInterface
    Field key_BufferedImageCacheable:BufferedImageInfo
    Field bufferedImage_BufferedImageCacheable_t:BufferedImage
    

    Method jinit_BufferedImageCacheable:BufferedImageCacheable(key:BufferedImageInfo)
        Self.key_BufferedImageCacheable = key
        Self.setBufferedImage(New BufferedImage.jinit_BufferedImage(key.getWidth(), key.getHeight(), key.getType()))
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.key_BufferedImageCacheable
    End Method
    

    Method getBufferedImage:BufferedImage()
        Return Self.bufferedImage_BufferedImageCacheable_t
    End Method
    

    Method setBufferedImage(bufferedImage_l:BufferedImage)
        Self.bufferedImage_BufferedImageCacheable_t = bufferedImage_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(" ")
        stringBuffer.append(Self.getKey().toString())
        Return stringBuffer.toString()
    End Method
End Type

Type BufferedImageCacheable_S
    Global jinst:BufferedImageCacheable_S

    Function jc:BufferedImageCacheable_S()
        If jinst = Null Then
            jinst = New BufferedImageCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

