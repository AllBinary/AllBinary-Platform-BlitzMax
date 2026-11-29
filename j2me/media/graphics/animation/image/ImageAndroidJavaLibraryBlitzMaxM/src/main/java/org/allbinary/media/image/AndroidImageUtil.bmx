' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Color Canvas Bitmap Paint MicroemuAndroidImageInterface Image Matrix

Type AndroidImageUtil Extends JObject

    Method jinit_AndroidImageUtil:AndroidImageUtil()
        Return Self
    End Method
    

    Method paintBitmap(bitmap_l:Bitmap, originalBitmap:Bitmap, paint_l:Paint)
        bitmap_l.eraseColor(Color_S.jc().TRANSPARENT)
        Local canvas_l:Canvas = New Canvas.jinit_Canvas()
        canvas_l.setBitmap(bitmap_l)
        canvas_l.drawBitmap(originalBitmap, 0.0:Float, 0.0:Float, paint_l)
    End Method
    

    Method paint(image_l:Image, originalImage:Image, paint_l:Paint)
        Local androidImage:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(image_l)
        androidImage.getBitmap().eraseColor(Color_S.jc().TRANSPARENT)
        Local canvas_l:Canvas = androidImage.getCanvas()
        Local originalAndroidImage:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(originalImage)
        canvas_l.drawBitmap(originalAndroidImage.getBitmap(), 0.0:Float, 0.0:Float, paint_l)
    End Method
    

    Method rotate(image_l:Image, originalImage:Image, matrix_l:Matrix, paint_l:Paint)
        Local androidImage:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(image_l)
        androidImage.getBitmap().eraseColor(Color_S.jc().TRANSPARENT)
        Local canvas_l:Canvas = androidImage.getCanvas()
        canvas_l.concat(matrix_l)
        Local originalAndroidImage:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(originalImage)
        canvas_l.drawBitmap(originalAndroidImage.getBitmap(), 0.0:Float, 0.0:Float, paint_l)
    End Method
End Type

Type AndroidImageUtil_S
    Global jinst:AndroidImageUtil_S
    Field instance:AndroidImageUtil

    Function jc:AndroidImageUtil_S()
        If jinst = Null Then
            jinst = New AndroidImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AndroidImageUtil.jinit_AndroidImageUtil()
    End Method
    

    Function getInstance:AndroidImageUtil()
        Return AndroidImageUtil_S.jc().instance
    End Function
End Type

