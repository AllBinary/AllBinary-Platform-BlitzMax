' Generated Code Do Not Modify
' package min3d.core
' juses GL10 EGLConfig

Interface Renderer
    Method onSurfaceCreated(gl:GL10, config:EGLConfig)
    Method onSurfaceChanged(gl:GL10, width:Int, height:Int)
    Method onDrawFrame(gl:GL10)
End Interface

Type Renderer_S
    Global jinst:Renderer_S

    Function jc:Renderer_S()
        If jinst = Null Then
            jinst = New Renderer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

