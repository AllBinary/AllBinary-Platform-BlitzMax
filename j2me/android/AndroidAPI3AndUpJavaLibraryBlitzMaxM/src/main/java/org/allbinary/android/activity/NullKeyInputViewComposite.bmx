' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses KeyInputViewCompositeInterface View RuntimeException Runnable

Type NullKeyInputViewComposite Extends JObject Implements KeyInputViewCompositeInterface

    Method jinit_NullKeyInputViewComposite:NullKeyInputViewComposite()
        Return Self
    End Method
    

    Method setKeyInputView(keyInputView:View)
    End Method
    

    Method getRootView:View()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getView:View()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method runOnUiThread(action:Runnable)
    End Method
End Type

Type NullKeyInputViewComposite_S
    Global jinst:NullKeyInputViewComposite_S
    Field NULL_KEY_INPUT_VIEW_COMPOSITE:NullKeyInputViewComposite

    Function jc:NullKeyInputViewComposite_S()
        If jinst = Null Then
            jinst = New NullKeyInputViewComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_KEY_INPUT_VIEW_COMPOSITE = New NullKeyInputViewComposite.jinit_NullKeyInputViewComposite()
    End Method
End Type

