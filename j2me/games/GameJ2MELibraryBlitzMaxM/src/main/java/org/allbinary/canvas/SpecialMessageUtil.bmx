' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses StringMaker Memory CommonSeps GameStatisticsFactory Features OpenGLFeatureFactory

Type SpecialMessageUtil Extends JObject

    Method jinit_SpecialMessageUtil:SpecialMessageUtil()
        Return Self
    End Method
    

    Method get:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Memory_S.getInfo())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(GameStatisticsFactory_S.getInstance().toString())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(" Option: ")
        If Features_S.getInstance().isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL_AUTO_SELECT) Then
            stringBuffer.append(OpenGLFeatureFactory_S.getInstance().OPENGL_AUTO_SELECT.getName())
        Else
            stringBuffer.append(OpenGLFeatureFactory_S.getInstance().OPENGL_MINIMUM.getName())
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type SpecialMessageUtil_S
    Global jinst:SpecialMessageUtil_S
    Field SINGLETON:SpecialMessageUtil

    Function jc:SpecialMessageUtil_S()
        If jinst = Null Then
            jinst = New SpecialMessageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New SpecialMessageUtil.jinit_SpecialMessageUtil()
    End Method
    

    Function getInstance:SpecialMessageUtil()
        Return SpecialMessageUtil_S.jc().SINGLETON
    End Function
End Type

