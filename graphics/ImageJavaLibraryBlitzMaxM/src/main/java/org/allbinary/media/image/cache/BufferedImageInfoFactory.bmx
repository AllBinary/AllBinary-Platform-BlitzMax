' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses StdUtil HashMap StringMaker BufferedImageInfo

Type BufferedImageInfoFactory Extends JObject
    

    Method jinit_BufferedImageInfoFactory:BufferedImageInfoFactory()
        Return Self
    End Method
End Type

Type BufferedImageInfoFactory_S
    Global jinst:BufferedImageInfoFactory_S
    Field hashMap_t:HashMap

    Function jc:BufferedImageInfoFactory_S()
        If jinst = Null Then
            jinst = New BufferedImageInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashMap_t = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Function getInstance:BufferedImageInfo(width:Int, height:Int, type_:Int)
        Local stringbuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringbuffer.appendint(width)
        stringbuffer.appendint(height)
        stringbuffer.appendint(type_)
        Local key:String = stringbuffer.toString()
        Local bufferedImageInfo_l:BufferedImageInfo = BufferedImageInfo(BufferedImageInfoFactory_S.jc().hashMap_t.get(key))
        If bufferedImageInfo_l = Null Then
            bufferedImageInfo_l = New BufferedImageInfo.jinit_BufferedImageInfo(width, height, type_)
            BufferedImageInfoFactory_S.jc().hashMap_t.put(key, bufferedImageInfo_l)
        End If
        Return bufferedImageInfo_l
    End Function
End Type

