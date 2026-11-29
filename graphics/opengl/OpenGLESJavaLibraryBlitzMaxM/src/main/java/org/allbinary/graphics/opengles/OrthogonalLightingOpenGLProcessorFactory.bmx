' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses NullOpenGLProcessorFactory OpenGLProcessor

Type OrthogonalLightingOpenGLProcessorFactory Extends JObject
    Field sceneLightingOrthogonalModeOpenGLProcessor:OpenGLProcessor
    Field sceneLightsOrthogonalModeOpenGLProcessor:OpenGLProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrthogonalLightingOpenGLProcessorFactory()
        Self.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
    End Method

    Method jinit_OrthogonalLightingOpenGLProcessorFactory:OrthogonalLightingOpenGLProcessorFactory()
        Self.jfields_OrthogonalLightingOpenGLProcessorFactory()
        Return Self
    End Method
End Type

Type OrthogonalLightingOpenGLProcessorFactory_S
    Global jinst:OrthogonalLightingOpenGLProcessorFactory_S
    Field instance:OrthogonalLightingOpenGLProcessorFactory

    Function jc:OrthogonalLightingOpenGLProcessorFactory_S()
        If jinst = Null Then
            jinst = New OrthogonalLightingOpenGLProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OrthogonalLightingOpenGLProcessorFactory.jinit_OrthogonalLightingOpenGLProcessorFactory()
    End Method
    

    Function getInstance:OrthogonalLightingOpenGLProcessorFactory()
        Return OrthogonalLightingOpenGLProcessorFactory_S.jc().instance
    End Function
End Type

