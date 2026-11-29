' Generated Code Do Not Modify
' package javax.microedition.khronos.egl
' juses RuntimeException

Type EGLConfig Extends JObject
    

    Method jinit_EGLConfig:EGLConfig()
        Throw New RuntimeException.jinit_RuntimeException()
        Return Self
    End Method
End Type

Type EGLConfig_S
    Global jinst:EGLConfig_S

    Function jc:EGLConfig_S()
        If jinst = Null Then
            jinst = New EGLConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

