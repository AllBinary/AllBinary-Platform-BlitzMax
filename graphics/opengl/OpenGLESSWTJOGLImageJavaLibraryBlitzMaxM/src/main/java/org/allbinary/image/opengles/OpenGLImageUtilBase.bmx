' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses RuntimeException OpenGLBitmap BasicColor IOException InputStream Exception

Type OpenGLImageUtilBase Extends JObject

    Method jinit_OpenGLImageUtilBase:OpenGLImageUtilBase()
        Return Self
    End Method
    

    Method paint:OpenGLBitmap(alphaBitmap:OpenGLBitmap, originalBitmap:OpenGLBitmap, index:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method paint:OpenGLBitmap(colorBitmap:OpenGLBitmap, originalBitmap:OpenGLBitmap, alpha:Int, basicColor_l:BasicColor)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createImage:OpenGLBitmap(name:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createImageFromInputStream:OpenGLBitmap(inputStream_l:InputStream)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLImageUtilBase_S
    Global jinst:OpenGLImageUtilBase_S

    Function jc:OpenGLImageUtilBase_S()
        If jinst = Null Then
            jinst = New OpenGLImageUtilBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

