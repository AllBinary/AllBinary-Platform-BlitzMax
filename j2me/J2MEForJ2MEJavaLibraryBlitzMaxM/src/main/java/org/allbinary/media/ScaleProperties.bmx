' Generated Code Do Not Modify
' package org.allbinary.media
' juses StringMaker CommonLabels

Type ScaleProperties Extends JObject
    Field scaleX:Float
    Field scaleY:Float
    Field scaleWidth:Int
    Field scaleHeight:Int
    Field shouldScale:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScaleProperties()
        Self.scaleX = 1.0:Float
        Self.scaleY = 1.0:Float
    End Method

    Method jinit_ScaleProperties:ScaleProperties()
        Self.jfields_ScaleProperties()
        Return Self
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().COLON_SEP).appendboolean(Self.shouldScale).append("scaleX: ").appendfloat(Self.scaleX).append("scaleY: ").appendfloat(Self.scaleY).append("scaleWidth: ").appendint(Self.scaleWidth).append("scaleHeight: ").appendint(Self.scaleHeight).toString()
    End Method
End Type

Type ScaleProperties_S
    Global jinst:ScaleProperties_S
    Field instance:ScaleProperties

    Function jc:ScaleProperties_S()
        If jinst = Null Then
            jinst = New ScaleProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScaleProperties.jinit_ScaleProperties()
    End Method
End Type

