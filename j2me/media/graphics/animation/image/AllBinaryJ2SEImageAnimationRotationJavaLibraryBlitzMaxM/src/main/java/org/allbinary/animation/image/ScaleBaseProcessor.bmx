' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses Image

Type ScaleBaseProcessor Extends JObject

    Method jinit_ScaleBaseProcessor:ScaleBaseProcessor()
        Return Self
    End Method
    

    Method update(originalImage:Image, originalImageArray:Image[], imageToShowArray:Image[], index:Int, scaleX:Float, scaleY:Float, maxScaleX:Float, maxScaleY:Float)
    End Method
End Type

Type ScaleBaseProcessor_S
    Global jinst:ScaleBaseProcessor_S
    Field instance:ScaleBaseProcessor

    Function jc:ScaleBaseProcessor_S()
        If jinst = Null Then
            jinst = New ScaleBaseProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScaleBaseProcessor.jinit_ScaleBaseProcessor()
    End Method
    

    Function getInstance:ScaleBaseProcessor()
        Return ScaleBaseProcessor_S.jc().instance
    End Function
End Type

