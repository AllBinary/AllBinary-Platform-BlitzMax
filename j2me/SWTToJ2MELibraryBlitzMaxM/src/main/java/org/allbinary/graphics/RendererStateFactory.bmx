' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Type RendererStateFactory Extends JObject
    Field loaded_RendererStateFactory:Int
    Field surfaceChanged_RendererStateFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RendererStateFactory()
        Self.loaded_RendererStateFactory = False
        Self.surfaceChanged_RendererStateFactory = False
    End Method

    Method jinit_RendererStateFactory:RendererStateFactory()
        Self.jfields_RendererStateFactory()
        Return Self
    End Method
    

    Method setLoaded(loaded:Int)
        Self.loaded_RendererStateFactory = loaded
    End Method
    

    Method isLoaded:Int()
        Return Self.loaded_RendererStateFactory
    End Method
    

    Method setSurfaceChanged(initialized:Int)
        Self.surfaceChanged_RendererStateFactory = initialized
    End Method
    

    Method isSurfaceChanged:Int()
        Return Self.surfaceChanged_RendererStateFactory
    End Method
End Type

Type RendererStateFactory_S
    Global jinst:RendererStateFactory_S
    Field instance:RendererStateFactory

    Function jc:RendererStateFactory_S()
        If jinst = Null Then
            jinst = New RendererStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RendererStateFactory.jinit_RendererStateFactory()
    End Method
    

    Function getInstance:RendererStateFactory()
        Return RendererStateFactory_S.jc().instance
    End Function
End Type

