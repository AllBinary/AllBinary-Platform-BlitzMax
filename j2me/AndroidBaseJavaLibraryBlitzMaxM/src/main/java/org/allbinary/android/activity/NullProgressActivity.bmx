' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses ProgressActivityInterface Runnable

Type NullProgressActivity Extends JObject Implements ProgressActivityInterface

    Method jinit_NullProgressActivity:NullProgressActivity()
        Return Self
    End Method
    

    Method runOnUiThread(action:Runnable)
    End Method
    

    Method onDismissTitleProgressBar()
    End Method
    

    Method onShowTitleProgressBar(value:Int, indeterminate:Int)
    End Method
    

    Method onTitleProgressBarSetProgress(value:Int)
    End Method
End Type

Type NullProgressActivity_S
    Global jinst:NullProgressActivity_S
    Field NULL_PROGRESS_ACTIVITY:NullProgressActivity

    Function jc:NullProgressActivity_S()
        If jinst = Null Then
            jinst = New NullProgressActivity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PROGRESS_ACTIVITY = New NullProgressActivity.jinit_NullProgressActivity()
    End Method
End Type

