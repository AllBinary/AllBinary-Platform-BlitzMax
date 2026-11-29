' Generated Code Do Not Modify
' package org.allbinary
' juses Image SwtResource

Type DisposalUtil Extends JObject

    Method jinit_DisposalUtil:DisposalUtil()
        Return Self
    End Method
    

    Method disposeImage(image_l:Image)
    End Method
    

    Method disposeResource(resource_l:SwtResource)
        If (Not resource_l.isDisposed()) Then
            resource_l.dispose()
        End If
    End Method
End Type

Type DisposalUtil_S
    Global jinst:DisposalUtil_S
    Field instance:DisposalUtil

    Function jc:DisposalUtil_S()
        If jinst = Null Then
            jinst = New DisposalUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DisposalUtil.jinit_DisposalUtil()
    End Method
    

    Function getInstance:DisposalUtil()
        Return DisposalUtil_S.jc().instance
    End Function
End Type

