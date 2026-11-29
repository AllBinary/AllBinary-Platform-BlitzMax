' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses OpenGLProcessor

Type NullOpenGLProcessorFactory Extends JObject

    Method jinit_NullOpenGLProcessorFactory:NullOpenGLProcessorFactory()
        Return Self
    End Method
End Type

Type NullOpenGLProcessorFactory_S
    Global jinst:NullOpenGLProcessorFactory_S
    Field instance:OpenGLProcessor

    Function jc:NullOpenGLProcessorFactory_S()
        If jinst = Null Then
            jinst = New NullOpenGLProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLProcessor.jinit_OpenGLProcessor()
    End Method
    

    Function getInstance:OpenGLProcessor()
        Return NullOpenGLProcessorFactory_S.jc().instance
    End Function
End Type

