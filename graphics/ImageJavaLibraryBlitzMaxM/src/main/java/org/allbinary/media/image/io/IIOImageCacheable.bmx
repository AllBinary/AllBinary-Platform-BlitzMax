' Generated Code Do Not Modify
' package org.allbinary.media.image.io
' juses CacheableInterface IIOImage BufferedImage StringMaker

Type IIOImageCacheable Extends JObject Implements CacheableInterface
    Field key_IIOImageCacheable:String
    Field iioImage_IIOImageCacheable_t:IIOImage
    

    Method jinit_IIOImageCacheable:IIOImageCacheable(key:String)
        Self.key_IIOImageCacheable = key
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.key_IIOImageCacheable
    End Method
    

    Method setBufferedImage(bufferedImage_l:BufferedImage)
        Self.setIioImage(New IIOImage.jinit_IIOImage(bufferedImage_l, Null, Null))
    End Method
    

    Method getIioImage:IIOImage()
        Return Self.iioImage_IIOImageCacheable_t
    End Method
    

    Method setIioImage(iioImage_l:IIOImage)
        Self.iioImage_IIOImageCacheable_t = iioImage_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(" Reusable IIOImage")
        Return stringBuffer.toString()
    End Method
End Type

Type IIOImageCacheable_S
    Global jinst:IIOImageCacheable_S

    Function jc:IIOImageCacheable_S()
        If jinst = Null Then
            jinst = New IIOImageCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

