' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses GL10

Type OpenGLESImageDraw Extends JObject

    Method jinit_OpenGLESImageDraw:OpenGLESImageDraw()
        Return Self
    End Method
    

    Method drawRegion(gl:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
    End Method
    

    Method draw(gl:GL10, x:Int, y:Int, z:Int)
    End Method
End Type

Type OpenGLESImageDraw_S
    Global jinst:OpenGLESImageDraw_S
    Field instance:OpenGLESImageDraw

    Function jc:OpenGLESImageDraw_S()
        If jinst = Null Then
            jinst = New OpenGLESImageDraw_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESImageDraw.jinit_OpenGLESImageDraw()
    End Method
    

    Function getInstance:OpenGLESImageDraw()
        Return OpenGLESImageDraw_S.jc().instance
    End Function
End Type

