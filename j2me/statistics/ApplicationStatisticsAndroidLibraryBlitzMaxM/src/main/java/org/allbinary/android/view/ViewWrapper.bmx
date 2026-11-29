' Generated Code Do Not Modify
' package org.allbinary.android.view
' juses BaseViewWrapper View

Type ViewWrapper Extends BaseViewWrapper
    Field view_ViewWrapper_t:View
    

    Method jinit_ViewWrapper:ViewWrapper(view_l:View)
        Self.jinit_BaseViewWrapper()
        Self.view_ViewWrapper_t = view_l
        Return Self
    End Method
    

    Method invalidate()
        Self.view_ViewWrapper_t.invalidate()
    End Method
    

    Method postInvalidate()
        Self.view_ViewWrapper_t.postInvalidate()
    End Method
End Type

Type ViewWrapper_S
    Global jinst:ViewWrapper_S

    Function jc:ViewWrapper_S()
        If jinst = Null Then
            jinst = New ViewWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

