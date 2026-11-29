' Generated Code Do Not Modify
' package org.allbinary.graphics.threed
' juses Runnable GLHolder MIDlet RatioProcessor RuntimeException Font

Type SWTJOGLProcessor Extends JObject Implements Runnable
    Field glHolder_t:GLHolder

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SWTJOGLProcessor()
        Self.glHolder_t = New SWTJOGLProcessor_j1.jinit_SWTJOGLProcessor_j1(Self)
    End Method

    Method jinit_SWTJOGLProcessor:SWTJOGLProcessor()
        Self.jfields_SWTJOGLProcessor()
        Return Self
    End Method
    

    Method init(display:Object, comp:Object)
    End Method
    

    Method isHolderCreated:Int()
        Return Self.glHolder_t.isCreated
    End Method
    

    Method setRenderer(renderer:Object)
    End Method
    

    Method isJOGL:Int()
        Return False
    End Method
    

    Method createSurface()
    End Method
    

    Method onSurfaceCreated()
    End Method
    

    Method onSurfaceChangedForEvent(event:Object)
    End Method
    

    Method onSurfaceChanged()
    End Method
    

    Method onSurfaceChangedWH(width:Int, height:Int)
    End Method
    

    Method addListener()
    End Method
    

    Method addListeners(midlet_l:MIDlet)
    End Method
    

    Method run()
    End Method
    

    Method clear()
    End Method
    

    Method setCustom(width:Int, height:Int, ratio:Float)
    End Method
    

    Method setRatioProcessor(ratioProcessor_l:RatioProcessor)
    End Method
    

    Method charWidth:Int(font_l:Font, ch:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method charsWidth:Int(font_l:Font, ch:Int[], offset:Int, length:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method stringWidth:Int(font_l:Font, str:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method substringWidth:Int(font_l:Font, str:String, offset:Int, len_:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type SWTJOGLProcessor_S
    Global jinst:SWTJOGLProcessor_S
    Field instance:SWTJOGLProcessor

    Function jc:SWTJOGLProcessor_S()
        If jinst = Null Then
            jinst = New SWTJOGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SWTJOGLProcessor.jinit_SWTJOGLProcessor()
    End Method
    

    Function getInstance:SWTJOGLProcessor()
        Return SWTJOGLProcessor_S.jc().instance
    End Function
End Type

Type SWTJOGLProcessor_j1 Extends GLHolder
    Field jouter:SWTJOGLProcessor

    Method jinit_SWTJOGLProcessor_j1:SWTJOGLProcessor_j1(jouter:SWTJOGLProcessor)
        Self.jouter = jouter
        Self.jinit_GLHolder()
        Return Self
    End Method


        Method run(renderer:Object)
        End Method
End Type

