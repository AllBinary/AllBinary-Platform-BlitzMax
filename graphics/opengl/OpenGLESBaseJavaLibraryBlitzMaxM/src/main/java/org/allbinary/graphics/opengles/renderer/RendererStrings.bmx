' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.renderer
' juses

Type RendererStrings Extends JObject
    Field ON_SURFACE_CREATED:String
    Field ON_SURFACE_CHANGED:String
    Field ON_DRAW_FRAME:String
    Field ON_DRAW_FRAME_THREED:String
    Field ON_DRAW_FRAME_2D:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RendererStrings()
        Self.ON_SURFACE_CREATED = "onSurfaceCreated"
        Self.ON_SURFACE_CHANGED = "onSurfaceChanged"
        Self.ON_DRAW_FRAME = "onDrawFrame"
        Self.ON_DRAW_FRAME_THREED = "onDrawFrameThreed"
        Self.ON_DRAW_FRAME_2D = "onDrawFrame2d"
    End Method

    Method jinit_RendererStrings:RendererStrings()
        Self.jfields_RendererStrings()
        Return Self
    End Method
End Type

Type RendererStrings_S
    Global jinst:RendererStrings_S
    Field instance:RendererStrings

    Function jc:RendererStrings_S()
        If jinst = Null Then
            jinst = New RendererStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RendererStrings.jinit_RendererStrings()
    End Method
    

    Function getInstance:RendererStrings()
        Return RendererStrings_S.jc().instance
    End Function
End Type

