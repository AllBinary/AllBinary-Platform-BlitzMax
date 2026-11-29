' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ScaleBaseProcessor LogUtil CommonStrings ImageScaleUtil Exception Image

Type ScaleProcessor Extends ScaleBaseProcessor
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field imageScaleUtil_ScaleProcessor_t:ImageScaleUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScaleProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.imageScaleUtil_ScaleProcessor_t = ImageScaleUtil_S.getInstance()
    End Method

    Method jinit_ScaleProcessor:ScaleProcessor()
        Self.jinit_ScaleBaseProcessor()
        Self.jfields_ScaleProcessor()
        Return Self
    End Method
    

    Method update(originalImage:Image, originalImageArray:Image[], ximageToShowArray:Image[], unused:Int, scaleX:Float, scaleY:Float, maxScaleX:Float, maxScaleY:Float)
        Try
            Self.imageScaleUtil_ScaleProcessor_t.scale2(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
End Type

Type ScaleProcessor_S
    Global jinst:ScaleProcessor_S
    Field instanceC:ScaleProcessor

    Function jc:ScaleProcessor_S()
        If jinst = Null Then
            jinst = New ScaleProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New ScaleProcessor.jinit_ScaleProcessor()
    End Method
    

    Function getInstance:ScaleBaseProcessor()
        Return ScaleProcessor_S.jc().instanceC
    End Function
End Type

