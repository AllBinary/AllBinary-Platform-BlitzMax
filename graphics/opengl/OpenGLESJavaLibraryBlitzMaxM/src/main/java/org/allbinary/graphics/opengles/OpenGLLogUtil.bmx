' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses GL10 StringMaker OpenGLStrings ForcedLogUtil PreLogUtil Image

Type OpenGLLogUtil Extends JObject
    Field MAX_TEXTURE_OpenGLLogUtil:String
    Field LOG_ERROR_OpenGLLogUtil:String
    Field IMAGE_OpenGLLogUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLLogUtil()
        Self.MAX_TEXTURE_OpenGLLogUtil = " Max Texture Size: "
        Self.LOG_ERROR_OpenGLLogUtil = "logError"
        Self.IMAGE_OpenGLLogUtil = " Image: "
    End Method

    Method jinit_OpenGLLogUtil:OpenGLLogUtil()
        Self.jfields_OpenGLLogUtil()
        Return Self
    End Method
    

    Method logError(gl:GL10)
        Local error:Int = gl.glGetError()
        If error <> GL10_S.jc().GL_NO_ERROR Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(OpenGLStrings_S.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            If error = 1281 Then
                stringBuffer.append(Self.MAX_TEXTURE_OpenGLLogUtil)
                Local maxTextureSize:Int[] = New Int[1]
                gl.glGetIntegerv(GL10_S.jc().GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            End If
            If error = 1280 Then
                Local jhaN72918:String = stringBuffer.toString(); PreLogUtil_S.put(jhaN72918, Self, OpenGLStrings_S.getInstance().SET_t)
            Else
                ForcedLogUtil_S.log(stringBuffer.toString(), Self)
            End If
        End If
    End Method
    

    Method logError(gl:GL10, image_l:Image)
        Local error:Int = gl.glGetError()
        If error <> GL10_S.jc().GL_NO_ERROR Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(OpenGLStrings_S.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            If error = 1281 Then
                stringBuffer.append(Self.MAX_TEXTURE_OpenGLLogUtil)
                Local maxTextureSize:Int[] = New Int[1]
                gl.glGetIntegerv(GL10_S.jc().GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            End If
            stringBuffer.append(Self.IMAGE_OpenGLLogUtil)
            stringBuffer.append(image_l.toString())
            PreLogUtil_S.put(stringBuffer.toString(), Self, Self.LOG_ERROR_OpenGLLogUtil)
        End If
    End Method
End Type

Type OpenGLLogUtil_S
    Global jinst:OpenGLLogUtil_S
    Field instance:OpenGLLogUtil

    Function jc:OpenGLLogUtil_S()
        If jinst = Null Then
            jinst = New OpenGLLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLLogUtil.jinit_OpenGLLogUtil()
    End Method
    

    Function getInstance:OpenGLLogUtil()
        Return OpenGLLogUtil_S.jc().instance
    End Function
End Type

