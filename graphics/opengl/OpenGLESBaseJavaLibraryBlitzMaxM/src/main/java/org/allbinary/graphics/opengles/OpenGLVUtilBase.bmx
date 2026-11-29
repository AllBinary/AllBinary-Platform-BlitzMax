' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses GL10

Type OpenGLVUtilBase Extends JObject

    Method jinit_OpenGLVUtilBase:OpenGLVUtilBase()
        Return Self
    End Method
    

    Method glTexEnvix(gl:GL10, target:Int, pname:Int, param:Int)
    End Method
    

    Method glTexParameterix(gl:GL10, target:Int, pname:Int, param:Int)
    End Method
    

    Method glGenerateMipmap(gl:GL10, textureId:Int, target:Int, generateMipMap:Int)
    End Method
End Type

Type OpenGLVUtilBase_S
    Global jinst:OpenGLVUtilBase_S

    Function jc:OpenGLVUtilBase_S()
        If jinst = Null Then
            jinst = New OpenGLVUtilBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

