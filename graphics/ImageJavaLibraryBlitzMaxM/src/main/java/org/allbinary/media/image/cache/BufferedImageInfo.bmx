' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses CommonLabels StringMaker

Type BufferedImageInfo Extends JObject
    Field width_BufferedImageInfo:Int
    Field height_BufferedImageInfo:Int
    Field type__BufferedImageInfo:Int
    

    Method jinit_BufferedImageInfo:BufferedImageInfo(width:Int, height:Int, type_:Int)
        Self.width_BufferedImageInfo = width
        Self.height_BufferedImageInfo = height
        Self.type__BufferedImageInfo = type_
        Return Self
    End Method
    

    Method getWidth:Int()
        Return Self.width_BufferedImageInfo
    End Method
    

    Method setWidth(width:Int)
        Self.width_BufferedImageInfo = width
    End Method
    

    Method getHeight:Int()
        Return Self.height_BufferedImageInfo
    End Method
    

    Method setHeight(height:Int)
        Self.height_BufferedImageInfo = height
    End Method
    

    Method getType:Int()
        Return Self.type__BufferedImageInfo
    End Method
    

    Method setType(type_:Int)
        Self.type__BufferedImageInfo = type_
    End Method
    

    Method toString:String()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("BufferedImageInfo -")
        stringBuffer.append(commonLabels_l.WIDTH_LABEL)
        stringBuffer.appendint(Self.getWidth())
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(Self.getHeight())
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(Self.getType())
        Return stringBuffer.toString()
    End Method
End Type

Type BufferedImageInfo_S
    Global jinst:BufferedImageInfo_S

    Function jc:BufferedImageInfo_S()
        If jinst = Null Then
            jinst = New BufferedImageInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

