' Generated Code Do Not Modify
' package org.allbinary.android.view
' juses

Type BaseViewWrapper Extends JObject

    Method jinit_BaseViewWrapper:BaseViewWrapper()
        Return Self
    End Method
    

    Method invalidate()
    End Method
    

    Method postInvalidate()
    End Method
End Type

Type BaseViewWrapper_S
    Global jinst:BaseViewWrapper_S
    Field NULL_VIEW_WRAPPER:BaseViewWrapper

    Function jc:BaseViewWrapper_S()
        If jinst = Null Then
            jinst = New BaseViewWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VIEW_WRAPPER = New BaseViewWrapper.jinit_BaseViewWrapper()
    End Method
End Type

