' Generated Code Do Not Modify
' package org.allbinary.image
' juses Image GL Graphics

Type PreResourceImageUtil Extends JObject

    Method jinit_PreResourceImageUtil:PreResourceImageUtil()
        Return Self
    End Method
    

    Method encapsulate:Image(image_l:Image)
        Return image_l
    End Method
    

    Method updateGL(gl_l:GL, image_l:Image)
    End Method
    

    Method update(graphics_l:Graphics, image_l:Image)
    End Method
End Type

Type PreResourceImageUtil_S
    Global jinst:PreResourceImageUtil_S
    Field instance:PreResourceImageUtil

    Function jc:PreResourceImageUtil_S()
        If jinst = Null Then
            jinst = New PreResourceImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PreResourceImageUtil.jinit_PreResourceImageUtil()
    End Method
    

    Function getInstance:PreResourceImageUtil()
        Return PreResourceImageUtil_S.jc().instance
    End Function
End Type

