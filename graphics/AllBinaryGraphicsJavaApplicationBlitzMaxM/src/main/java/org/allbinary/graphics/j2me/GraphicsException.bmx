' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me
' juses Exception LogUtil GuiLog

Type GraphicsException Extends Exception
    Field logUtil_t:LogUtil
    Field guiLog_GraphicsException_t:GuiLog

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GraphicsException()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.guiLog_GraphicsException_t = GuiLog_S.getInstance()
    End Method
    

    Method jinit_GraphicsException:GraphicsException(msg:String, obj:Object, method_:String)
        Self.jinit_Exception(msg)
        Self.jfields_GraphicsException()
        Try
            Self.guiLog_GraphicsException_t.showDialog(msg)
            Self.logUtil_t.put(msg, obj, method_, Self)
        Catch e:Exception
        End Try
        Return Self
    End Method
    

    Method jinit_GraphicsException:GraphicsException(msg:String, className:String, method_:String)
        Self.jinit_Exception(msg)
        Self.jfields_GraphicsException()
        Try
            Self.guiLog_GraphicsException_t.showDialog(msg)
            Self.logUtil_t.put(msg, className, method_, Self)
        Catch e:Exception
        End Try
        Return Self
    End Method
End Type

Type GraphicsException_S
    Global jinst:GraphicsException_S

    Function jc:GraphicsException_S()
        If jinst = Null Then
            jinst = New GraphicsException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

