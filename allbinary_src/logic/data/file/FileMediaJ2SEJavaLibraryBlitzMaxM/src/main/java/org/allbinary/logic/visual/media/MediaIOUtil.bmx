' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses ImageIO

Type MediaIOUtil Extends JObject

    Method jinit_MediaIOUtil:MediaIOUtil()
        Return Self
    End Method
    

    Method getReaderFormatNames:String[]()
        Return ImageIO_S.getReaderFormatNames()
    End Method
    

    Method getWriterFormatNames:String[]()
        Return ImageIO_S.getWriterFormatNames()
    End Method
End Type

Type MediaIOUtil_S
    Global jinst:MediaIOUtil_S
    Field instance:MediaIOUtil

    Function jc:MediaIOUtil_S()
        If jinst = Null Then
            jinst = New MediaIOUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MediaIOUtil.jinit_MediaIOUtil()
    End Method
    

    Function getInstance:MediaIOUtil()
        Return MediaIOUtil_S.jc().instance
    End Function
End Type

