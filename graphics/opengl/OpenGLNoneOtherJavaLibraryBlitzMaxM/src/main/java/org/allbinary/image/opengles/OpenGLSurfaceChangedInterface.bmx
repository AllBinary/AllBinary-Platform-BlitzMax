' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses GL Exception

Interface OpenGLSurfaceChangedInterface
    Method set(gl_l:GL)
End Interface

Type OpenGLSurfaceChangedInterface_S
    Global jinst:OpenGLSurfaceChangedInterface_S

    Function jc:OpenGLSurfaceChangedInterface_S()
        If jinst = Null Then
            jinst = New OpenGLSurfaceChangedInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

