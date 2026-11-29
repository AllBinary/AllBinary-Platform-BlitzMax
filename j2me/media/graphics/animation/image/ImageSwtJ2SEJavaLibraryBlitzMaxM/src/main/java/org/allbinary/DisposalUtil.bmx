' Generated Code Do Not Modify
' package org.allbinary
' juses CommonStrings MicroemuSwtMutableImage SwtResource Image JSystem

Type DisposalUtil Extends JObject
    Field commonStrings_DisposalUtil_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DisposalUtil()
        Self.commonStrings_DisposalUtil_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_DisposalUtil:DisposalUtil()
        Self.jfields_DisposalUtil()
        Return Self
    End Method
    

    Method disposeImage(image_l:Image)
        If image_l = Null Then
            Return
        End If
        If image_l.isMutable() Then
            Local mutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            Self.disposeResource(SwtResource(mutableImage.getImage()))
        Else
        End If
    End Method
    

    Method disposeResource(resource_l:SwtResource)
        If (Not resource_l.isDisposed()) Then
            JR.out_println(Self.commonStrings_DisposalUtil_t.CLOSE)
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

