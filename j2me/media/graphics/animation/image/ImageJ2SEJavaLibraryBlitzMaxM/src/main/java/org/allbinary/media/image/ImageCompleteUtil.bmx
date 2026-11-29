' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image Exception

Type ImageCompleteUtil Extends JObject

    Method jinit_ImageCompleteUtil:ImageCompleteUtil()
        Return Self
    End Method
    

    Method waitForImage(image_l:Image, name:String)
    End Method
End Type

Type ImageCompleteUtil_S
    Global jinst:ImageCompleteUtil_S
    Field instance:ImageCompleteUtil

    Function jc:ImageCompleteUtil_S()
        If jinst = Null Then
            jinst = New ImageCompleteUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageCompleteUtil.jinit_ImageCompleteUtil()
    End Method
    

    Function getInstance:ImageCompleteUtil()
        Return ImageCompleteUtil_S.jc().instance
    End Function
End Type

