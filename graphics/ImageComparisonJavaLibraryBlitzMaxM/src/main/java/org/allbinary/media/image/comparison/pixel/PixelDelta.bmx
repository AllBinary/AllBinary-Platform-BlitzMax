' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.pixel
' juses CacheableInterface GPoint ColorDelta StringMaker TsUtil CommonSeps

Type PixelDelta Extends JObject Implements CacheableInterface
    Field point_PixelDelta:GPoint
    Field colorDelta_PixelDelta_t:ColorDelta
    Field key_PixelDelta:Object
    

    Method jinit_PixelDelta:PixelDelta(point:GPoint, colorDelta_l:ColorDelta)
        Self.setPoint(point)
        Self.setColorDelta(colorDelta_l)
        Self.key_PixelDelta = PixelDelta_S.getKey(Self.getPoint(), Self.getColorDelta())
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.key_PixelDelta
    End Method
    

    Method getPoint:GPoint()
        Return Self.point_PixelDelta
    End Method
    

    Method setPoint(point:GPoint)
        Self.point_PixelDelta = point
    End Method
    

    Method getColorDelta:ColorDelta()
        Return Self.colorDelta_PixelDelta_t
    End Method
    

    Method setColorDelta(colorDelta_l:ColorDelta)
        Self.colorDelta_PixelDelta_t = colorDelta_l
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("PixelDelta: Point: ").append(Self.point_PixelDelta.toString()).append(CommonSeps_S.getInstance().SPACE).append(Self.colorDelta_PixelDelta_t.toString()).toString()
    End Method
End Type

Type PixelDelta_S
    Global jinst:PixelDelta_S

    Function jc:PixelDelta_S()
        If jinst = Null Then
            jinst = New PixelDelta_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getKey:Object(point:GPoint, colorDelta_l:ColorDelta)
        Return New StringMaker.jinit_StringMaker().appendint(TsUtil_S.getInstance().hashCode(point)).append(CommonSeps_S.getInstance().UNDERSCORE).append(colorDelta_l.getKey().toString()).toString()
    End Function
End Type

