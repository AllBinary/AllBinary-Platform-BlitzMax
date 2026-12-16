' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.renderer
' juses LogUtil CommonStrings RendererStrings InitEmulatorFactory PreLogUtil Thread Exception GL10 EGLConfig

Type EmulatorCustomRenderer Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field renderStrings:RendererStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EmulatorCustomRenderer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.renderStrings = RendererStrings_S.getInstance()
    End Method

    Method jinit_EmulatorCustomRenderer:EmulatorCustomRenderer()
        Self.jfields_EmulatorCustomRenderer()
        Return Self
    End Method
    

    Method onSurfaceCreated(gl:GL10, eglConfig_l:EGLConfig)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.renderStrings.ON_SURFACE_CREATED)
        Local initEmulatorFactory_l:InitEmulatorFactory = InitEmulatorFactory(InitEmulatorFactory_S.getInstance())
        If (Not initEmulatorFactory_l.isInitEmulator()) Then
            Try
                Local WAIT_FOR_EMULATOR:String = "Waiting on Emulator Initialization"
                #jl1
                While (Not initEmulatorFactory_l.isInitEmulator())
                    PreLogUtil_S.put(WAIT_FOR_EMULATOR, Self, Self.renderStrings.ON_SURFACE_CREATED)
                    Thread_S.sleep(180)
                Wend
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.renderStrings.ON_SURFACE_CREATED, e)
            End Try
        End If
    End Method
End Type

Type EmulatorCustomRenderer_S
    Global jinst:EmulatorCustomRenderer_S

    Function jc:EmulatorCustomRenderer_S()
        If jinst = Null Then
            jinst = New EmulatorCustomRenderer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

