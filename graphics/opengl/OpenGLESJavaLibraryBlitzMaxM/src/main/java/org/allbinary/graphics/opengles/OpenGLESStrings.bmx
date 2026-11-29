' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses RuntimeException GL10 Exception Graphics

Type OpenGLESStrings Extends JObject

    Method jinit_OpenGLESStrings:OpenGLESStrings()
        Return Self
    End Method
    

    Method set(gl:GL10)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method initFont(gl:GL10, width:Int, height:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method update(gl:GL10, width:Int, height:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method drawChar(gl:GL10, graphics_l:Graphics, character:Int, x:Int, y:Int, anchor:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method drawChars(gl:GL10, graphics_l:Graphics, data:Int[], offset:Int, length:Int, x:Int, y:Int, anchor:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method drawString(gl:GL10, graphics_l:Graphics, string__l:String, x:Int, y:Int, anchor:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method drawSubstring(gl:GL10, graphics_l:Graphics, string__l:String, offset:Int, len_:Int, x:Int, y:Int, anchor:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method charWidth:Int(ch:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method charsWidth:Int(ch:Int[], offset:Int, length:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method stringWidth:Int(string__l:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method stringWidth:Int(string__l:String, offset:Int, len_:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLESStrings_S
    Global jinst:OpenGLESStrings_S

    Function jc:OpenGLESStrings_S()
        If jinst = Null Then
            jinst = New OpenGLESStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

