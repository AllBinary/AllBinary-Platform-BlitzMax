' Generated Code Do Not Modify
' package org.allbinary.emulator.device
' juses TrueTypeFontUtilBase OpenGLESImage RuntimeException Image BasicColor GL10

Type TrueTypeFontUtil Extends TrueTypeFontUtilBase
    Field fontImage:OpenGLESImage

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrueTypeFontUtil()
        Self.fontImage = OpenGLESImage_S.jc().NULL_OPENGL_IMAGE
    End Method
    

    Method jinit_TrueTypeFontUtil:TrueTypeFontUtil()
        Self.jinit_TrueTypeFontUtilBase(1)
        Self.jfields_TrueTypeFontUtil()
        Return Self
    End Method
    

    Method getAsTextureSize:Int(textureSize:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellSize:Int(cellSize:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getFontBitmap:Image(filename:String, fontSize:Int, cellSize:Int, basicColor_l:BasicColor)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method saveFontAtlasAsFile()
    End Method
    

    Method getFontBitmapGL:Image(gl:GL10, filename:String, cellSize:Int, basicColor_l:BasicColor)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getFontWidths:Int[](filename:String, fontSize:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TrueTypeFontUtil_S
    Global jinst:TrueTypeFontUtil_S
    Field instance:TrueTypeFontUtil

    Function jc:TrueTypeFontUtil_S()
        If jinst = Null Then
            jinst = New TrueTypeFontUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TrueTypeFontUtil.jinit_TrueTypeFontUtil()
    End Method
    

    Function getInstance:TrueTypeFontUtil()
        Return TrueTypeFontUtil_S.jc().instance
    End Function
End Type

